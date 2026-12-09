namespace Autoprize

def PHqc1924Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PHqc1924Decap true g r = g ∧ PHqc1924Decap false g r = r ∧
     PHqc1924Decap true g r ≠ PHqc1924Decap false g r)

end Autoprize
