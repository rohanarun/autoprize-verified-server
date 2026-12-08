namespace Autoprize

structure ByteRange where
  firstPos : Nat
  lastPos : Nat
  totalLen : Nat
  deriving DecidableEq, Repr

def validByteRange (r : ByteRange) : Prop :=
  r.firstPos <= r.lastPos ∧ r.lastPos < r.totalLen

def rangePayloadLen (r : ByteRange) : Nat :=
  r.lastPos - r.firstPos + 1

def Statement : Prop :=
  (∀ r : ByteRange, validByteRange r → 1 <= rangePayloadLen r ∧ rangePayloadLen r <= r.totalLen) ∧
  (∀ r : ByteRange, validByteRange r → r.firstPos = 0 → r.lastPos + 1 = r.totalLen → rangePayloadLen r = r.totalLen)

end Autoprize
