namespace Autoprize

def PRsaPss40965Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PRsaPss40965Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PRsaPss40965Climb h idx = 0

end Autoprize
