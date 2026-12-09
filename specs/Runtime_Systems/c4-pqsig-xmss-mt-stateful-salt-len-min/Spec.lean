namespace Autoprize

def PXmssMtStateful9CheckSalt (saltLen : Nat) : Bool := decide (12 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PXmssMtStateful9CheckSalt s1 = true → s1 ≤ s2 → PXmssMtStateful9CheckSalt s2 = true

end Autoprize
