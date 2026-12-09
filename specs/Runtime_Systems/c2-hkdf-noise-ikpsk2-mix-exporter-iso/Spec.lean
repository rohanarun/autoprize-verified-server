namespace Autoprize

def PNoiseIkpsk2Mix6ExportTag (ctxId keyLen : Nat) : Nat :=
  ctxId * 257 + keyLen

def Statement : Prop :=
  ∀ c1 c2 k1 k2 : Nat, k1 ≤ 256 → k2 ≤ 256 →
    PNoiseIkpsk2Mix6ExportTag c1 k1 = PNoiseIkpsk2Mix6ExportTag c2 k2 → c1 = c2 ∧ k1 = k2

end Autoprize
