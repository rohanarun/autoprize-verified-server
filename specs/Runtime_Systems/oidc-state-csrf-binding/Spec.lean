namespace Autoprize

structure OauthSession where
  expectedState : Option Nat
  completedLogins : Nat
  deriving DecidableEq, Repr

inductive CallbackStep : OauthSession → OauthSession → Prop where
  | acceptCallback (s : OauthSession) (presented : Nat)
      (hMatch : s.expectedState = some presented) :
      CallbackStep s { expectedState := none, completedLogins := s.completedLogins + 1 }

inductive CallbackReach : OauthSession → OauthSession → Prop where
  | refl (s : OauthSession) : CallbackReach s s
  | step {s1 s2 s3 : OauthSession} : CallbackStep s1 s2 → CallbackReach s2 s3 → CallbackReach s1 s3

def Statement : Prop :=
  ∀ (st : Nat) (s : OauthSession),
    CallbackReach { expectedState := some st, completedLogins := 0 } s →
    s.completedLogins ≤ 1 ∧
    (s.completedLogins = 1 → s.expectedState = none) ∧
    (s.completedLogins = 0 → s.expectedState = some st)

end Autoprize