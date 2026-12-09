namespace Autoprize

def PEbpfRingbufResv3SlotStart (idx : Nat) : Nat := idx * 64

def Statement : Prop :=
  ∀ i j : Nat, i < j → PEbpfRingbufResv3SlotStart i + 64 ≤ PEbpfRingbufResv3SlotStart j

end Autoprize
