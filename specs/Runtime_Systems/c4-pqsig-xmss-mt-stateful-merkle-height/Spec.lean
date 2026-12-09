namespace Autoprize

def PXmssMtStateful5Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PXmssMtStateful5Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PXmssMtStateful5Climb h idx = 0

end Autoprize
