namespace Autoprize

def PRsaPss20485Climb : Nat → Nat → Nat
  | 0, idx => idx
  | h + 1, idx => PRsaPss20485Climb h (idx / 2)

def Statement : Prop :=
  ∀ h idx : Nat, idx < 2 ^ h → PRsaPss20485Climb h idx = 0

end Autoprize
