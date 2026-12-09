namespace Autoprize

def PBikeL11AddMod (a b : Nat) : Nat := (a + b) % 257

def Statement : Prop :=
  ∀ a b : Nat, PBikeL11AddMod (a % 257) (b % 257) = PBikeL11AddMod a b

end Autoprize
