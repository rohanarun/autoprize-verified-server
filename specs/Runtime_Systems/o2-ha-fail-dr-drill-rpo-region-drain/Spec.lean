namespace Autoprize

def PO2HaFailDrDrillRpo9Drain : Nat → Nat → Nat
  | 0, a => a
  | k + 1, a => PO2HaFailDrDrillRpo9Drain k (a - 1)

def Statement : Prop :=
  ∀ n : Nat, PO2HaFailDrDrillRpo9Drain n n = 0

end Autoprize
