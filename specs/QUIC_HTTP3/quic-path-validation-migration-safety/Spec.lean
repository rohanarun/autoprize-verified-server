namespace Autoprize

structure PathState where
  activeAddr : Nat
  pending    : List (Nat × Nat) -- (addr, token)
  validated  : List Nat
  deriving DecidableEq

inductive Step : PathState -> PathState -> Prop where
  | sendChallenge (s : PathState) (addr tok : Nat) :
      Step s { s with pending := (addr, tok) :: s.pending }
  | recvResponse (s : PathState) (addr tok : Nat) :
      (addr, tok) ∈ s.pending ->
      Step s {
        activeAddr := addr
        pending := s.pending.erase (addr, tok)
        validated := addr :: s.validated }

inductive Reachable (initAddr : Nat) : PathState -> Prop where
  | base : Reachable initAddr { activeAddr := initAddr, pending := [], validated := [initAddr] }
  | step {s s' : PathState} : Reachable initAddr s -> Step s s' -> Reachable initAddr s'

def Statement : Prop :=
  ∀ initAddr s, Reachable initAddr s ->
    s.activeAddr ∈ s.validated ∧
    initAddr ∈ s.validated

end Autoprize
