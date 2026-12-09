namespace Autoprize

def PAuditHashChain9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PAuditHashChain9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PAuditHashChain9AppendN k len = len + k

end Autoprize
