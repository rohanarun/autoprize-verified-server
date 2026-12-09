namespace Autoprize

def PFalcon5129CheckSalt (saltLen : Nat) : Bool := decide (512 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PFalcon5129CheckSalt s1 = true → s1 ≤ s2 → PFalcon5129CheckSalt s2 = true

end Autoprize
