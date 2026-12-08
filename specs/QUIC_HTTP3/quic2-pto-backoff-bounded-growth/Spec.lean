namespace Autoprize

structure PtoState where
  basePto : Nat
  ptoCount : Nat
  deriving DecidableEq, Repr

def effectivePto (s : PtoState) : Nat :=
  s.basePto * (2 ^ s.ptoCount)

inductive PtoStep : PtoState → PtoState → Prop where
  | onTimeout (s : PtoState) :
      PtoStep s { s with ptoCount := s.ptoCount + 1 }
  | onAck (s : PtoState) :
      PtoStep s { s with ptoCount := 0 }

inductive PtoReach : PtoState → PtoState → Prop where
  | refl (s : PtoState) : PtoReach s s
  | step {s1 s2 s3 : PtoState} : PtoStep s1 s2 → PtoReach s2 s3 → PtoReach s1 s3

def Statement : Prop :=
  (∀ s0 s1 : PtoState, PtoReach s0 s1 → s1.basePto = s0.basePto ∧ s0.basePto ≤ effectivePto s1) ∧
  (∀ s : PtoState, effectivePto { s with ptoCount := s.ptoCount + 1 } = 2 * effectivePto s) ∧
  (∀ s : PtoState, effectivePto { s with ptoCount := 0 } = s.basePto)

end Autoprize