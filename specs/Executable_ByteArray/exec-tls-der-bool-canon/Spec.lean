namespace Autoprize

def EExecTlsDerBoolCanonValidByte (b : UInt8) : Bool :=
  decide (1 ≤ b.toNat ∧ b.toNat ≤ 64)

def EExecTlsDerBoolCanonAllValid (bs : List UInt8) : Bool :=
  bs.all EExecTlsDerBoolCanonValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecTlsDerBoolCanonAllValid bs = true → x ∈ bs → 1 ≤ x.toNat ∧ x.toNat ≤ 64

end Autoprize
