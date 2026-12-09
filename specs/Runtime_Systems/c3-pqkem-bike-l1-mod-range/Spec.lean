namespace Autoprize

def PBikeL10Reduce (x : Nat) : Nat := x % 257

def Statement : Prop :=
  ∀ x y : Nat, PBikeL10Reduce (x + y) < 257 ∧ PBikeL10Reduce (x * y) < 257

end Autoprize
