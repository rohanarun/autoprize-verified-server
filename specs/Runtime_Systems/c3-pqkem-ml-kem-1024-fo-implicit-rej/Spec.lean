namespace Autoprize

def PMlKem10244Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PMlKem10244Decap true g r = g ∧ PMlKem10244Decap false g r = r ∧
     PMlKem10244Decap true g r ≠ PMlKem10244Decap false g r)

end Autoprize
