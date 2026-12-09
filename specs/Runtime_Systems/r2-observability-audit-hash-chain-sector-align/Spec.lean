namespace Autoprize

def PAuditHashChain4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PAuditHashChain4Align sz ∧ PAuditHashChain4Align sz % 1 = 0

end Autoprize
