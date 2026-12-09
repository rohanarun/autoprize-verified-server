namespace Autoprize

def PMlDsa879CheckSalt (saltLen : Nat) : Bool := decide (8 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PMlDsa879CheckSalt s1 = true → s1 ≤ s2 → PMlDsa879CheckSalt s2 = true

end Autoprize
