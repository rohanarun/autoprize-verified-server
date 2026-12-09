namespace Autoprize

def PAuditHashChain6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PAuditHashChain6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PAuditHashChain6Drain n n = 0

end Autoprize
