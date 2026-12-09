namespace Autoprize

def PEcdsaP384Lows9CheckSalt (saltLen : Nat) : Bool := decide (48 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PEcdsaP384Lows9CheckSalt s1 = true → s1 ≤ s2 → PEcdsaP384Lows9CheckSalt s2 = true

end Autoprize
