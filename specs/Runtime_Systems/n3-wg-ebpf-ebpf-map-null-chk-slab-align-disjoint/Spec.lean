namespace Autoprize

def PEbpfMapNullChk3SlotStart (idx : Nat) : Nat := idx * 8

def Statement : Prop :=
  ∀ i j : Nat, i < j → PEbpfMapNullChk3SlotStart i + 8 ≤ PEbpfMapNullChk3SlotStart j

end Autoprize
