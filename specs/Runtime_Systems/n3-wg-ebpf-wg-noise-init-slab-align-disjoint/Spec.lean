namespace Autoprize

def PWgNoiseInit3SlotStart (idx : Nat) : Nat := idx * 32

def Statement : Prop :=
  ∀ i j : Nat, i < j → PWgNoiseInit3SlotStart i + 32 ≤ PWgNoiseInit3SlotStart j

end Autoprize
