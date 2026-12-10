namespace Autoprize

def EExecDbPipeHttpWalValidByte (b : UInt8) : Bool :=
  decide (16 ≤ b.toNat ∧ b.toNat ≤ 79)

def EExecDbPipeHttpWalAllValid (bs : List UInt8) : Bool :=
  bs.all EExecDbPipeHttpWalValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecDbPipeHttpWalAllValid bs = true → x ∈ bs → 16 ≤ x.toNat ∧ x.toNat ≤ 79

end Autoprize
