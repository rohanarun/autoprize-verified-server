namespace Autoprize

def PSlhDsa256s9CheckSalt (saltLen : Nat) : Bool := decide (8 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PSlhDsa256s9CheckSalt s1 = true → s1 ≤ s2 → PSlhDsa256s9CheckSalt s2 = true

end Autoprize
