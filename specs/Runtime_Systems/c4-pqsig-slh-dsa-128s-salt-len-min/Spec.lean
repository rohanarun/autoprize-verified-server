namespace Autoprize

def PSlhDsa128s9CheckSalt (saltLen : Nat) : Bool := decide (7 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PSlhDsa128s9CheckSalt s1 = true → s1 ≤ s2 → PSlhDsa128s9CheckSalt s2 = true

end Autoprize
