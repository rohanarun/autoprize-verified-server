namespace Autoprize

def PMlKem5124Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PMlKem5124Decap true g r = g ∧ PMlKem5124Decap false g r = r ∧
     PMlKem5124Decap true g r ≠ PMlKem5124Decap false g r)

end Autoprize
