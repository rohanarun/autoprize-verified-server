namespace Autoprize

def PO2HaFailSplitBrainQuor9Drain : Nat → Nat → Nat
  | 0, a => a
  | k + 1, a => PO2HaFailSplitBrainQuor9Drain k (a - 1)

def Statement : Prop :=
  ∀ n : Nat, PO2HaFailSplitBrainQuor9Drain n n = 0

end Autoprize
