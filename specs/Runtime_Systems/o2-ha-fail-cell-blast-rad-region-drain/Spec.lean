namespace Autoprize

def PO2HaFailCellBlastRad9Drain : Nat → Nat → Nat
  | 0, a => a
  | k + 1, a => PO2HaFailCellBlastRad9Drain k (a - 1)

def Statement : Prop :=
  ∀ n : Nat, PO2HaFailCellBlastRad9Drain n n = 0

end Autoprize
