namespace Autoprize

def PFalcon10249CheckSalt (saltLen : Nat) : Bool := decide (1024 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PFalcon10249CheckSalt s1 = true → s1 ≤ s2 → PFalcon10249CheckSalt s2 = true

end Autoprize
