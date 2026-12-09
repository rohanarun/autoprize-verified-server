namespace Autoprize

def PRsaPss20489CheckSalt (saltLen : Nat) : Bool := decide (32 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PRsaPss20489CheckSalt s1 = true → s1 ≤ s2 → PRsaPss20489CheckSalt s2 = true

end Autoprize
