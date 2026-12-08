namespace Autoprize

structure AcceptorState where
  maxPromised : Nat
  maxAccepted : Nat
  acceptedVal : Option Nat

inductive AcceptorStep : AcceptorState → AcceptorState → Prop
  | promise (s : AcceptorState) (b : Nat) (h : s.maxPromised < b) :
      AcceptorStep s ⟨b, s.maxAccepted, s.acceptedVal⟩
  | accept (s : AcceptorState) (b v : Nat) (h : s.maxPromised ≤ b) :
      AcceptorStep s ⟨b, b, some v⟩

inductive AcceptorReach : AcceptorState → AcceptorState → Prop
  | refl (s : AcceptorState) : AcceptorReach s s
  | step {s1 s2 s3 : AcceptorState} : AcceptorReach s1 s2 → AcceptorStep s2 s3 → AcceptorReach s1 s3

def Statement : Prop :=
  ∀ s0 s : AcceptorState,
    s0.maxAccepted ≤ s0.maxPromised →
    AcceptorReach s0 s →
    s.maxAccepted ≤ s.maxPromised ∧ s0.maxPromised ≤ s.maxPromised

end Autoprize