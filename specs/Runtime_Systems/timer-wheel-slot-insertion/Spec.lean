namespace Autoprize

def wheelSlot (w tick : Nat) : Nat :=
  tick % w

def advanceTick (now d : Nat) : Nat :=
  now + d

def Statement : Prop :=
  ∀ (w now d : Nat),
    w > 0 →
    wheelSlot w (now + d) < w ∧
    wheelSlot w (advanceTick now d) = (wheelSlot w now + d % w) % w

end Autoprize