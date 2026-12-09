namespace Autoprize

def PLmsHssOts9CheckSalt (saltLen : Nat) : Bool := decide (8 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PLmsHssOts9CheckSalt s1 = true → s1 ≤ s2 → PLmsHssOts9CheckSalt s2 = true

end Autoprize
