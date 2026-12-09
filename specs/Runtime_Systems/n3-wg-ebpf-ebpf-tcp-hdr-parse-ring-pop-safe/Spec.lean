namespace Autoprize

structure PEbpfTcpHdrParse2Ring where
  head : Nat
  tail : Nat

def PEbpfTcpHdrParse2Pop (r : PEbpfTcpHdrParse2Ring) : PEbpfTcpHdrParse2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfTcpHdrParse2Ring, r.head ≤ r.tail →
    (PEbpfTcpHdrParse2Pop r).head ≤ (PEbpfTcpHdrParse2Pop r).tail ∧ r.head ≤ (PEbpfTcpHdrParse2Pop r).head

end Autoprize
