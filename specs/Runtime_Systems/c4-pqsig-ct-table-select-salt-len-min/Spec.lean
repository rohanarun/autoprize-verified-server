namespace Autoprize

def PCtTableSelect9CheckSalt (saltLen : Nat) : Bool := decide (4 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PCtTableSelect9CheckSalt s1 = true → s1 ≤ s2 → PCtTableSelect9CheckSalt s2 = true

end Autoprize
