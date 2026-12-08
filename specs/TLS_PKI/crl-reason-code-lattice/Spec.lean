namespace Autoprize

inductive CertRevState where
  | active
  | onHold
  | permanent
  deriving DecidableEq, Repr

inductive RevStep : CertRevState → CertRevState → Prop where
  | placeHold : RevStep CertRevState.active CertRevState.onHold
  | releaseHold : RevStep CertRevState.onHold CertRevState.active
  | revokeActive : RevStep CertRevState.active CertRevState.permanent
  | revokeHold : RevStep CertRevState.onHold CertRevState.permanent

inductive RevReach : CertRevState → CertRevState → Prop where
  | refl (s : CertRevState) : RevReach s s
  | step {a b c : CertRevState} : RevStep a b → RevReach b c → RevReach a c

def Statement : Prop :=
  (∀ s, RevReach CertRevState.permanent s → s = CertRevState.permanent) ∧
  (RevReach CertRevState.active CertRevState.permanent) ∧
  (RevReach CertRevState.onHold CertRevState.active)

end Autoprize
