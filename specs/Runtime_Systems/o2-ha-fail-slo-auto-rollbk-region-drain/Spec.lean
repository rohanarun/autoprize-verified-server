namespace Autoprize

def PO2HaFailSloAutoRollbk9Drain : Nat → Nat → Nat
  | 0, a => a
  | k + 1, a => PO2HaFailSloAutoRollbk9Drain k (a - 1)

def Statement : Prop :=
  ∀ n : Nat, PO2HaFailSloAutoRollbk9Drain n n = 0

end Autoprize
