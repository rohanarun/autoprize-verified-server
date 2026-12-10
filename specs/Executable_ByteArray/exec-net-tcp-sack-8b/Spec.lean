namespace Autoprize

def EExecNetTcpSack8bValidByte (b : UInt8) : Bool :=
  decide (4 ≤ b.toNat ∧ b.toNat ≤ 67)

def EExecNetTcpSack8bAllValid (bs : List UInt8) : Bool :=
  bs.all EExecNetTcpSack8bValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecNetTcpSack8bAllValid bs = true → x ∈ bs → 4 ≤ x.toNat ∧ x.toNat ≤ 67

end Autoprize
