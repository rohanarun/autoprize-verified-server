namespace Autoprize

def PO2HaFailShardRebalQuor9Drain : Nat → Nat → Nat
  | 0, a => a
  | k + 1, a => PO2HaFailShardRebalQuor9Drain k (a - 1)

def Statement : Prop :=
  ∀ n : Nat, PO2HaFailShardRebalQuor9Drain n n = 0

end Autoprize
