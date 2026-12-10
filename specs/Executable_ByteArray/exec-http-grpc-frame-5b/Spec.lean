namespace Autoprize

def EExecHttpGrpcFrame5bValidByte (b : UInt8) : Bool :=
  decide (1 ≤ b.toNat ∧ b.toNat ≤ 64)

def EExecHttpGrpcFrame5bAllValid (bs : List UInt8) : Bool :=
  bs.all EExecHttpGrpcFrame5bValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecHttpGrpcFrame5bAllValid bs = true → x ∈ bs → 1 ≤ x.toNat ∧ x.toNat ≤ 64

end Autoprize
