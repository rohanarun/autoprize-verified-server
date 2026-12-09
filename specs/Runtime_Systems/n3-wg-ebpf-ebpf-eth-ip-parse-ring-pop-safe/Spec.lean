namespace Autoprize

structure PEbpfEthIpParse2Ring where
  head : Nat
  tail : Nat

def PEbpfEthIpParse2Pop (r : PEbpfEthIpParse2Ring) : PEbpfEthIpParse2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfEthIpParse2Ring, r.head ≤ r.tail →
    (PEbpfEthIpParse2Pop r).head ≤ (PEbpfEthIpParse2Pop r).tail ∧ r.head ≤ (PEbpfEthIpParse2Pop r).head

end Autoprize
