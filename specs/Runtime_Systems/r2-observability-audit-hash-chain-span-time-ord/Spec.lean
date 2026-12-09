namespace Autoprize

def PAuditHashChain8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PAuditHashChain8Finish s e ∧ PAuditHashChain8Finish s e - s + s = PAuditHashChain8Finish s e

end Autoprize
