namespace Autoprize

def PTls13MaxFragLen4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 2048 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 2048 →
    PTls13MaxFragLen4Enqueue used add ≤ 2048 ∧ used ≤ PTls13MaxFragLen4Enqueue used add

end Autoprize
