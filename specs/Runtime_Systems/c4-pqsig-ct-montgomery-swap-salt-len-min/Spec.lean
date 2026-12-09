namespace Autoprize

def PCtMontgomerySwap9CheckSalt (saltLen : Nat) : Bool := decide (2 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PCtMontgomerySwap9CheckSalt s1 = true → s1 ≤ s2 → PCtMontgomerySwap9CheckSalt s2 = true

end Autoprize
