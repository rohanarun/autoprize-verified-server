namespace Autoprize

def PWalReplSlotPin4Align (sz : Nat) : Nat := ((sz + 16 - 1) / 16) * 16

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalReplSlotPin4Align sz ∧ PWalReplSlotPin4Align sz % 16 = 0

end Autoprize
