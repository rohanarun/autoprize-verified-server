namespace Autoprize

structure PEbpfTcpHdrParse1Ring where
  head : Nat
  tail : Nat

def PEbpfTcpHdrParse1Push (r : PEbpfTcpHdrParse1Ring) : PEbpfTcpHdrParse1Ring :=
  if r.tail - r.head < 1500 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfTcpHdrParse1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1500 →
    (PEbpfTcpHdrParse1Push r).head ≤ (PEbpfTcpHdrParse1Push r).tail ∧
    (PEbpfTcpHdrParse1Push r).tail - (PEbpfTcpHdrParse1Push r).head ≤ 1500

end Autoprize
