namespace Autoprize

def EExecServerProxyHopStripValidByte (b : UInt8) : Bool :=
  decide (1 ≤ b.toNat ∧ b.toNat ≤ 64)

def EExecServerProxyHopStripAllValid (bs : List UInt8) : Bool :=
  bs.all EExecServerProxyHopStripValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecServerProxyHopStripAllValid bs = true → x ∈ bs → 1 ≤ x.toNat ∧ x.toNat ≤ 64

end Autoprize
