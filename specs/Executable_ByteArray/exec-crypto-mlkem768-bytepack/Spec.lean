namespace Autoprize

def EExecCryptoMlkem768BytepackValidByte (b : UInt8) : Bool :=
  decide (2 ≤ b.toNat ∧ b.toNat ≤ 65)

def EExecCryptoMlkem768BytepackAllValid (bs : List UInt8) : Bool :=
  bs.all EExecCryptoMlkem768BytepackValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecCryptoMlkem768BytepackAllValid bs = true → x ∈ bs → 2 ≤ x.toNat ∧ x.toNat ≤ 65

end Autoprize
