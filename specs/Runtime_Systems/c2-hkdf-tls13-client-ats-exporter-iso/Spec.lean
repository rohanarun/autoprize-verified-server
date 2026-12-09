namespace Autoprize

def PTls13ClientAts6ExportTag (ctxId keyLen : Nat) : Nat :=
  ctxId * 385 + keyLen

def Statement : Prop :=
  ∀ c1 c2 k1 k2 : Nat, k1 ≤ 384 → k2 ≤ 384 →
    PTls13ClientAts6ExportTag c1 k1 = PTls13ClientAts6ExportTag c2 k2 → c1 = c2 ∧ k1 = k2

end Autoprize
