namespace Autoprize

structure CacheEntry where
  etag : Nat
  body : Nat
  deriving DecidableEq

structure State where
  originEtag  : Nat -> Nat            -- url -> current ETag
  etagBody    : Nat -> Nat -> Nat     -- (url, etag) -> immutable body
  noStore     : Nat -> Bool           -- url -> true if private / Cache-Control: no-store
  cache       : Nat -> Option CacheEntry
  served      : List (Nat × Nat × Nat)  -- (url, etag, body) served to clients

def initState (etagBody : Nat -> Nat -> Nat) (noStore : Nat -> Bool) : State :=
  { originEtag := fun _ => 0
    etagBody   := etagBody
    noStore    := noStore
    cache      := fun _ => none
    served     := [] }

def doFetchAndCache (s : State) (url : Nat) : State :=
  let et := s.originEtag url
  let b  := s.etagBody url et
  { s with
    cache  := fun u => if u = url && !s.noStore url then some { etag := et, body := b } else s.cache u
    served := (url, et, b) :: s.served }

inductive Step : State -> State -> Prop where
  | originUpdate (s : State) (url newEtag : Nat)
      (hNew : newEtag > s.originEtag url) :
      Step s { s with originEtag := fun u => if u = url then newEtag else s.originEtag u }
  | fetchAndCache (s : State) (url : Nat) :
      Step s (doFetchAndCache s url)
  | serveCacheHit (s : State) (url : Nat) (ce : CacheEntry)
      (hHit : s.cache url = some ce)
      (hFresh : ce.etag = s.originEtag url) :
      Step s { s with served := (url, ce.etag, ce.body) :: s.served }
  | evict (s : State) (url : Nat) :
      Step s { s with cache := fun u => if u = url then none else s.cache u }

inductive Reachable (etagBody : Nat -> Nat -> Nat) (noStore : Nat -> Bool) : State -> Prop where
  | init : Reachable etagBody noStore (initState etagBody noStore)
  | step {s s' : State} : Reachable etagBody noStore s -> Step s s' -> Reachable etagBody noStore s'

/-- HTTP Cache Coherence & Privacy Safety:
    (1) No url marked no-store is ever stored in the proxy cache;
    (2) Every cached entry and every served (url, etag, body) matches the exact origin representation etagBody url etag. -/
def Statement : Prop :=
  ∀ (etagBody : Nat -> Nat -> Nat) (noStore : Nat -> Bool) (s : State),
    Reachable etagBody noStore s ->
    (∀ url, noStore url = true -> s.cache url = none) ∧
    (∀ url ce, s.cache url = some ce -> ce.body = etagBody url ce.etag) ∧
    (∀ url et b, (url, et, b) ∈ s.served -> b = etagBody url et)

end Autoprize
