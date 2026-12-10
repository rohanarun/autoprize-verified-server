namespace Autoprize

def PO2HaFailRegionDrain09Drain : Nat → Nat → Nat
  | 0, a => a
  | k + 1, a => PO2HaFailRegionDrain09Drain k (a - 1)

def Statement : Prop :=
  ∀ n : Nat, PO2HaFailRegionDrain09Drain n n = 0

end Autoprize
