namespace Autoprize

def PRsaPss40969CheckSalt (saltLen : Nat) : Bool := decide (64 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PRsaPss40969CheckSalt s1 = true → s1 ≤ s2 → PRsaPss40969CheckSalt s2 = true

end Autoprize
