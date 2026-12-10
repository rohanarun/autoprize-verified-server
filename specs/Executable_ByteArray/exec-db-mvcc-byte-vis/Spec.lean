namespace Autoprize

def EExecDbMvccByteVisValidByte (b : UInt8) : Bool :=
  decide (8 ≤ b.toNat ∧ b.toNat ≤ 71)

def EExecDbMvccByteVisAllValid (bs : List UInt8) : Bool :=
  bs.all EExecDbMvccByteVisValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecDbMvccByteVisAllValid bs = true → x ∈ bs → 8 ≤ x.toNat ∧ x.toNat ≤ 71

end Autoprize
