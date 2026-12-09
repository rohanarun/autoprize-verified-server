namespace Autoprize

def PTls13ResumptionSecret6ExportTag (ctxId keyLen : Nat) : Nat :=
  ctxId * 257 + keyLen

def Statement : Prop :=
  ∀ c1 c2 k1 k2 : Nat, k1 ≤ 256 → k2 ≤ 256 →
    PTls13ResumptionSecret6ExportTag c1 k1 = PTls13ResumptionSecret6ExportTag c2 k2 → c1 = c2 ∧ k1 = k2

end Autoprize
