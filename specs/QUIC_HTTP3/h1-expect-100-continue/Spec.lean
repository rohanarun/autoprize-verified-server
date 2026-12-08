namespace Autoprize

inductive ExpectState where
  | awaitContinue
  | sendingBody
  | done
  deriving DecidableEq, Repr

inductive ExpectStep : ExpectState → ExpectState → Prop where
  | got100 : ExpectStep ExpectState.awaitContinue ExpectState.sendingBody
  | earlyReject : ExpectStep ExpectState.awaitContinue ExpectState.done
  | bodyFinished : ExpectStep ExpectState.sendingBody ExpectState.done

inductive ExpectReach : ExpectState → ExpectState → Prop where
  | refl (s : ExpectState) : ExpectReach s s
  | step {a b c : ExpectState} : ExpectStep a b → ExpectReach b c → ExpectReach a c

def Statement : Prop :=
  (∀ s, ExpectReach ExpectState.done s → s = ExpectState.done) ∧
  (¬ ExpectReach ExpectState.sendingBody ExpectState.awaitContinue) ∧
  (ExpectReach ExpectState.awaitContinue ExpectState.done)

end Autoprize
