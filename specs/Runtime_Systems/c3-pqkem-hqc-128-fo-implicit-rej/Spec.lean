namespace Autoprize

def PHqc1284Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PHqc1284Decap true g r = g ∧ PHqc1284Decap false g r = r ∧
     PHqc1284Decap true g r ≠ PHqc1284Decap false g r)

end Autoprize
