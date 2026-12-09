namespace Autoprize

structure PEbpfEthIpParse1Ring where
  head : Nat
  tail : Nat

def PEbpfEthIpParse1Push (r : PEbpfEthIpParse1Ring) : PEbpfEthIpParse1Ring :=
  if r.tail - r.head < 1500 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfEthIpParse1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1500 →
    (PEbpfEthIpParse1Push r).head ≤ (PEbpfEthIpParse1Push r).tail ∧
    (PEbpfEthIpParse1Push r).tail - (PEbpfEthIpParse1Push r).head ≤ 1500

end Autoprize
