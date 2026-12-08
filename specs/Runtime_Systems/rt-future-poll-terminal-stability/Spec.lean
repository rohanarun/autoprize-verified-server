namespace Autoprize

inductive FutureState where
  | pending
  | ready (val : Nat)
  | cancelled
  deriving DecidableEq

inductive FutureStep : FutureState → FutureState → Prop
  | pollPending : FutureStep FutureState.pending FutureState.pending
  | complete (v : Nat) : FutureStep FutureState.pending (FutureState.ready v)
  | cancel : FutureStep FutureState.pending FutureState.cancelled

inductive FutureReach : FutureState → FutureState → Prop
  | refl (s : FutureState) : FutureReach s s
  | step {s1 s2 s3 : FutureState} : FutureReach s1 s2 → FutureStep s2 s3 → FutureReach s1 s3

def IsTerminal : FutureState → Prop
  | FutureState.pending => False
  | FutureState.ready _ => True
  | FutureState.cancelled => True

def Statement : Prop :=
  ∀ s1 s2 : FutureState,
    IsTerminal s1 →
    FutureReach s1 s2 →
    s2 = s1

end Autoprize