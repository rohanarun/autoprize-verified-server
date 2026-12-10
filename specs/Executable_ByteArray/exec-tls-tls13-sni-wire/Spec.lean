namespace Autoprize

def EExecTlsTls13SniWireValidByte (b : UInt8) : Bool :=
  decide (3 ≤ b.toNat ∧ b.toNat ≤ 66)

def EExecTlsTls13SniWireAllValid (bs : List UInt8) : Bool :=
  bs.all EExecTlsTls13SniWireValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecTlsTls13SniWireAllValid bs = true → x ∈ bs → 3 ≤ x.toNat ∧ x.toNat ≤ 66

end Autoprize
