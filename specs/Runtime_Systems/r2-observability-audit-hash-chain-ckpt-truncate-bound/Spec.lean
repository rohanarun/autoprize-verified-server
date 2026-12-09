namespace Autoprize

def PAuditHashChain2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PAuditHashChain2SafeTrunc r s ≤ r ∧ PAuditHashChain2SafeTrunc r s ≤ s

end Autoprize
