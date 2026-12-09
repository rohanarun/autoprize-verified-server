namespace Autoprize

def PSlhDsa192s9CheckSalt (saltLen : Nat) : Bool := decide (7 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PSlhDsa192s9CheckSalt s1 = true → s1 ≤ s2 → PSlhDsa192s9CheckSalt s2 = true

end Autoprize
