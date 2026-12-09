namespace Autoprize

def PTailSampleDeterm6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PTailSampleDeterm6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PTailSampleDeterm6Drain n n = 0

end Autoprize
