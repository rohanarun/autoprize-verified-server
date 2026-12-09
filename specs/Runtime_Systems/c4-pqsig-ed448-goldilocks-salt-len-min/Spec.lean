namespace Autoprize

def PEd448Goldilocks9CheckSalt (saltLen : Nat) : Bool := decide (57 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PEd448Goldilocks9CheckSalt s1 = true → s1 ≤ s2 → PEd448Goldilocks9CheckSalt s2 = true

end Autoprize
