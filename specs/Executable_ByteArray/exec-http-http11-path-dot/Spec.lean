namespace Autoprize

def EExecHttpHttp11PathDotValidByte (b : UInt8) : Bool :=
  decide (46 ≤ b.toNat ∧ b.toNat ≤ 109)

def EExecHttpHttp11PathDotAllValid (bs : List UInt8) : Bool :=
  bs.all EExecHttpHttp11PathDotValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecHttpHttp11PathDotAllValid bs = true → x ∈ bs → 46 ≤ x.toNat ∧ x.toNat ≤ 109

end Autoprize
