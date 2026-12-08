namespace Autoprize

structure PtoState where
  ptoCount   : Nat
  currentPto : Nat
  deriving DecidableEq

inductive Step (basePto : Nat) : PtoState -> PtoState -> Prop where
  | onTimeout (s : PtoState) :
      Step basePto s { ptoCount := s.ptoCount + 1, currentPto := s.currentPto * 2 }
  | onAck (s : PtoState) :
      Step basePto s { ptoCount := 0, currentPto := basePto }

inductive Reachable (basePto : Nat) : PtoState -> Prop where
  | base : Reachable basePto { ptoCount := 0, currentPto := basePto }
  | step {s s' : PtoState} : Reachable basePto s -> Step basePto s s' -> Reachable basePto s'

def Statement : Prop :=
  ∀ basePto s, Reachable basePto s ->
    s.currentPto = basePto * 2 ^ s.ptoCount ∧
    basePto ≤ s.currentPto

end Autoprize
