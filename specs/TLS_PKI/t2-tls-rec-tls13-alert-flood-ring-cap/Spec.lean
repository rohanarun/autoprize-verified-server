namespace Autoprize

def PTls13AlertFlood4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 64 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 64 →
    PTls13AlertFlood4Enqueue used add ≤ 64 ∧ used ≤ PTls13AlertFlood4Enqueue used add

end Autoprize
