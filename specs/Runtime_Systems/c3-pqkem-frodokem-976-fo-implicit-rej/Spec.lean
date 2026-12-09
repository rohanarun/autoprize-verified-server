namespace Autoprize

def PFrodokem9764Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PFrodokem9764Decap true g r = g ∧ PFrodokem9764Decap false g r = r ∧
     PFrodokem9764Decap true g r ≠ PFrodokem9764Decap false g r)

end Autoprize
