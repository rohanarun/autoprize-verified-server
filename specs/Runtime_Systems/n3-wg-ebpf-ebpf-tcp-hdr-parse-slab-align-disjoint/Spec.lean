namespace Autoprize

def PEbpfTcpHdrParse3SlotStart (idx : Nat) : Nat := idx * 54

def Statement : Prop :=
  ∀ i j : Nat, i < j → PEbpfTcpHdrParse3SlotStart i + 54 ≤ PEbpfTcpHdrParse3SlotStart j

end Autoprize
