namespace Autoprize

def PEcdsaP256Rfc69795Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PEcdsaP256Rfc69795Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PEcdsaP256Rfc69795Climb h idx = 0

end Autoprize
