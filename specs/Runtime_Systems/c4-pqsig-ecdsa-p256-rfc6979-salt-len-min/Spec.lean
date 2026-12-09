namespace Autoprize

def PEcdsaP256Rfc69799CheckSalt (saltLen : Nat) : Bool := decide (32 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PEcdsaP256Rfc69799CheckSalt s1 = true → s1 ≤ s2 → PEcdsaP256Rfc69799CheckSalt s2 = true

end Autoprize
