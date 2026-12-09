namespace Autoprize

def PMlDsa449CheckSalt (saltLen : Nat) : Bool := decide (4 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PMlDsa449CheckSalt s1 = true → s1 ≤ s2 → PMlDsa449CheckSalt s2 = true

end Autoprize
