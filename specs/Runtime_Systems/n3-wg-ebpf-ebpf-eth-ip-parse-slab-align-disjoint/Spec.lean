namespace Autoprize

def PEbpfEthIpParse3SlotStart (idx : Nat) : Nat := idx * 34

def Statement : Prop :=
  ∀ i j : Nat, i < j → PEbpfEthIpParse3SlotStart i + 34 ≤ PEbpfEthIpParse3SlotStart j

end Autoprize
