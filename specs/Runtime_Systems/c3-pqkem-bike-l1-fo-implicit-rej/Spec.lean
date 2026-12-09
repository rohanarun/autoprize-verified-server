namespace Autoprize

def PBikeL14Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PBikeL14Decap true g r = g ∧ PBikeL14Decap false g r = r ∧
     PBikeL14Decap true g r ≠ PBikeL14Decap false g r)

end Autoprize
