namespace Autoprize

def PSpanTimestampOrd6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PSpanTimestampOrd6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PSpanTimestampOrd6Drain n n = 0

end Autoprize
