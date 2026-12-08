namespace Autoprize

def effectivePoolSize (total healthy panicThreshold : Nat) : Nat :=
  if healthy * 100 < total * panicThreshold then total else healthy

def Statement : Prop :=
  ∀ total healthy panicThreshold : Nat,
    healthy ≤ total →
    0 < total →
    0 < panicThreshold →
    0 < effectivePoolSize total healthy panicThreshold ∧
    effectivePoolSize total healthy panicThreshold ≤ total

end Autoprize