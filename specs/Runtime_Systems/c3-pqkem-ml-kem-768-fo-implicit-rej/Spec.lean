namespace Autoprize

def PMlKem7684Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PMlKem7684Decap true g r = g ∧ PMlKem7684Decap false g r = r ∧
     PMlKem7684Decap true g r ≠ PMlKem7684Decap false g r)

end Autoprize
