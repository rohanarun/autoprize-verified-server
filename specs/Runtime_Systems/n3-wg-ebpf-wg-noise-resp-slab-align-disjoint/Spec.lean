namespace Autoprize

def PWgNoiseResp3SlotStart (idx : Nat) : Nat := idx * 32

def Statement : Prop :=
  ∀ i j : Nat, i < j → PWgNoiseResp3SlotStart i + 32 ≤ PWgNoiseResp3SlotStart j

end Autoprize
