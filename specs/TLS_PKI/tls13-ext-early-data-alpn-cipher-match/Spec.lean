namespace Autoprize

structure TicketMeta where
  cipher : Nat
  alpn : String
  maxEarlyData : Nat

structure EarlyDataReq where
  cipher : Nat
  alpn : String
  dataLen : Nat

def acceptEarlyData (t : TicketMeta) (r : EarlyDataReq) : Bool :=
  (r.cipher == t.cipher) && (r.alpn == t.alpn) && (r.dataLen ≤ t.maxEarlyData)

def Statement : Prop :=
  ∀ (t : TicketMeta) (r : EarlyDataReq),
    acceptEarlyData t r = true ↔
    (r.cipher = t.cipher ∧ r.alpn = t.alpn ∧ r.dataLen ≤ t.maxEarlyData)

end Autoprize