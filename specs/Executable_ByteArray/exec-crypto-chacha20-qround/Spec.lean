namespace Autoprize

def EExecCryptoChacha20QroundValidByte (b : UInt8) : Bool :=
  decide (16 ≤ b.toNat ∧ b.toNat ≤ 79)

def EExecCryptoChacha20QroundAllValid (bs : List UInt8) : Bool :=
  bs.all EExecCryptoChacha20QroundValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecCryptoChacha20QroundAllValid bs = true → x ∈ bs → 16 ≤ x.toNat ∧ x.toNat ≤ 79

end Autoprize
