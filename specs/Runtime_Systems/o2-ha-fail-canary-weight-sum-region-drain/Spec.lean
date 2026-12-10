namespace Autoprize

def PO2HaFailCanaryWeightSum9Drain : Nat → Nat → Nat
  | 0, a => a
  | k + 1, a => PO2HaFailCanaryWeightSum9Drain k (a - 1)

def Statement : Prop :=
  ∀ n : Nat, PO2HaFailCanaryWeightSum9Drain n n = 0

end Autoprize
