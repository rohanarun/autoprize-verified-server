namespace Autoprize

def EExecServerWebhookSigHdrValidByte (b : UInt8) : Bool :=
  decide (32 ≤ b.toNat ∧ b.toNat ≤ 95)

def EExecServerWebhookSigHdrAllValid (bs : List UInt8) : Bool :=
  bs.all EExecServerWebhookSigHdrValidByte

def Statement : Prop :=
  ∀ (bs : List UInt8) (x : UInt8),
    EExecServerWebhookSigHdrAllValid bs = true → x ∈ bs → 32 ≤ x.toNat ∧ x.toNat ≤ 95

end Autoprize
