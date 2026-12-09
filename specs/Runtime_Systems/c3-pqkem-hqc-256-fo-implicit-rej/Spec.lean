namespace Autoprize

def PHqc2564Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PHqc2564Decap true g r = g ∧ PHqc2564Decap false g r = r ∧
     PHqc2564Decap true g r ≠ PHqc2564Decap false g r)

end Autoprize
