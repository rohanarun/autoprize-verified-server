namespace Autoprize

def EExecNetVlan8021q4bValidByte (b : UInt8) : Bool :=
  decide (4 ≤ b.toNat ∧ b.toNat ≤ 67)

def EExecNetVlan8021q4bAllValid (bs : List UInt8) : Bool :=
  bs.all EExecNetVlan8021q4bValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecNetVlan8021q4bAllValid bs = true → x ∈ bs → 4 ≤ x.toNat ∧ x.toNat ≤ 67

end Autoprize
