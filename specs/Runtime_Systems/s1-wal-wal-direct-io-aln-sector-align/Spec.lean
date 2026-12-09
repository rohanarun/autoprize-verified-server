namespace Autoprize

def PWalDirectIoAln4Align (sz : Nat) : Nat := ((sz + 512 - 1) / 512) * 512

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalDirectIoAln4Align sz ∧ PWalDirectIoAln4Align sz % 512 = 0

end Autoprize
