namespace Autoprize

inductive KeyUsage where
  | encryptDecrypt
  | signVerify
  | keyWrap
deriving DecidableEq

structure HsmKey where
  usage : KeyUsage
  extractable : Bool
  opsLog : List KeyUsage

inductive HsmStep : HsmKey → HsmKey → Prop where
  | useKey (k : HsmKey) :
      HsmStep k { usage := k.usage, extractable := k.extractable, opsLog := k.usage :: k.opsLog }
  | lockExport (k : HsmKey) :
      HsmStep k { usage := k.usage, extractable := false, opsLog := k.opsLog }

inductive HsmReach (init : HsmKey) : HsmKey → Prop where
  | start : HsmReach init init
  | step {k1 k2} : HsmReach init k1 → HsmStep k1 k2 → HsmReach init k2

def Statement : Prop :=
  ∀ (u : KeyUsage) (k : HsmKey),
    HsmReach { usage := u, extractable := false, opsLog := [] } k →
    k.usage = u ∧
    k.extractable = false ∧
    (∀ op ∈ k.opsLog, op = u)

end Autoprize