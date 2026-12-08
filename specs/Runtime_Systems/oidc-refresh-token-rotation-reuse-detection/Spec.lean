namespace Autoprize

structure RefreshFamily where
  activeToken : Nat
  usedTokens : List Nat
  familyRevoked : Bool
  deriving DecidableEq, Repr

inductive RefreshStep : RefreshFamily → RefreshFamily → Prop where
  | rotateValid (f : RefreshFamily)
      (hLive : f.familyRevoked = false) :
      RefreshStep f {
        activeToken := f.activeToken + 1
        usedTokens := f.activeToken :: f.usedTokens
        familyRevoked := false
      }
  | detectReuse (f : RefreshFamily) (tok : Nat)
      (hUsed : tok ∈ f.usedTokens) :
      RefreshStep f { f with familyRevoked := true }

inductive RefreshReach : RefreshFamily → RefreshFamily → Prop where
  | refl (f : RefreshFamily) : RefreshReach f f
  | step {f1 f2 f3 : RefreshFamily} : RefreshStep f1 f2 → RefreshReach f2 f3 → RefreshReach f1 f3

def Statement : Prop :=
  (∀ (t0 : Nat) (f : RefreshFamily),
    RefreshReach { activeToken := t0, usedTokens := [], familyRevoked := false } f →
    ∀ u : Nat, u ∈ f.usedTokens → u < f.activeToken) ∧
  (∀ f1 f2 : RefreshFamily,
    f1.familyRevoked = true →
    RefreshReach f1 f2 →
    f2.familyRevoked = true ∧ f2.activeToken = f1.activeToken)

end Autoprize