namespace Autoprize

def PSlhDsa128f9CheckSalt (saltLen : Nat) : Bool := decide (22 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PSlhDsa128f9CheckSalt s1 = true → s1 ≤ s2 → PSlhDsa128f9CheckSalt s2 = true

end Autoprize
