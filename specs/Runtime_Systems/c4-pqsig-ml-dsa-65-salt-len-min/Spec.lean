namespace Autoprize

def PMlDsa659CheckSalt (saltLen : Nat) : Bool := decide (6 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PMlDsa659CheckSalt s1 = true → s1 ≤ s2 → PMlDsa659CheckSalt s2 = true

end Autoprize
