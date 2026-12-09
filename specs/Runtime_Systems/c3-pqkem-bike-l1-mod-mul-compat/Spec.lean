namespace Autoprize

def PBikeL12MulMod (a b : Nat) : Nat := (a * b) % 257

def Statement : Prop :=
  ∀ a b : Nat, PBikeL12MulMod (a % 257) (b % 257) = PBikeL12MulMod a b

end Autoprize
