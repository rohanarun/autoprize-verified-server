namespace Autoprize

structure CachedResp where
  key        : Nat
  isPrivate  : Bool
  isNoStore  : Bool
  hadAuthReq : Bool
  isPublic   : Bool
  deriving DecidableEq

def cacheableShared (r : CachedResp) : Bool :=
  !r.isPrivate && !r.isNoStore && (!r.hadAuthReq || r.isPublic)

inductive Step : List CachedResp -> List CachedResp -> Prop where
  | maybeStore (cache : List CachedResp) (r : CachedResp) :
      Step cache (if cacheableShared r then r :: cache else cache)
  | evict (cache : List CachedResp) (r : CachedResp) :
      Step (r :: cache) cache

inductive Reachable : List CachedResp -> Prop where
  | base : Reachable []
  | step {c c' : List CachedResp} : Reachable c -> Step c c' -> Reachable c'

def Statement : Prop :=
  ∀ cache, Reachable cache ->
    ∀ r ∈ cache,
      r.isPrivate = false ∧
      r.isNoStore = false ∧
      (r.hadAuthReq = true -> r.isPublic = true)

end Autoprize
