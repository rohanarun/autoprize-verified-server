namespace Autoprize

def PFrodokem13444Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PFrodokem13444Decap true g r = g ∧ PFrodokem13444Decap false g r = r ∧
     PFrodokem13444Decap true g r ≠ PFrodokem13444Decap false g r)

end Autoprize
