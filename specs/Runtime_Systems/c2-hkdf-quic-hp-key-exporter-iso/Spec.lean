namespace Autoprize

def PQuicHpKey6ExportTag (ctxId keyLen : Nat) : Nat :=
  ctxId * 129 + keyLen

def Statement : Prop :=
  ∀ c1 c2 k1 k2 : Nat, k1 ≤ 128 → k2 ≤ 128 →
    PQuicHpKey6ExportTag c1 k1 = PQuicHpKey6ExportTag c2 k2 → c1 = c2 ∧ k1 = k2

end Autoprize
