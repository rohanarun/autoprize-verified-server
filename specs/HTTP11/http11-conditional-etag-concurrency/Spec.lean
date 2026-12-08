namespace Autoprize

structure StoreState where
  version : Nat
  commits : List (Nat × Nat) -- (matchedEtag, newVersion)
  deriving DecidableEq

inductive Step : StoreState -> StoreState -> Prop where
  | condWrite (s : StoreState) (clientEtag : Nat) :
      clientEtag = s.version ->
      Step s { version := s.version + 1, commits := (clientEtag, s.version + 1) :: s.commits }
  | rejectStale (s : StoreState) (clientEtag : Nat) :
      clientEtag ≠ s.version ->
      Step s s

inductive Reachable : StoreState -> Prop where
  | base : Reachable { version := 0, commits := [] }
  | step {s s' : StoreState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    s.commits.length = s.version ∧
    (∀ c ∈ s.commits, c.2 = c.1 + 1 ∧ c.2 ≤ s.version) ∧
    (s.commits.map Prod.snd).Nodup

end Autoprize
