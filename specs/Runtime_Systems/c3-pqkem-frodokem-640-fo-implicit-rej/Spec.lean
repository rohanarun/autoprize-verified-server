namespace Autoprize

def PFrodokem6404Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PFrodokem6404Decap true g r = g ∧ PFrodokem6404Decap false g r = r ∧
     PFrodokem6404Decap true g r ≠ PFrodokem6404Decap false g r)

end Autoprize
