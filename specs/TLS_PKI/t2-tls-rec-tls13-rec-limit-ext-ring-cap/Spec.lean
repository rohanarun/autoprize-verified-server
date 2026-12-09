namespace Autoprize

def PTls13RecLimitExt4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 4096 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 4096 →
    PTls13RecLimitExt4Enqueue used add ≤ 4096 ∧ used ≤ PTls13RecLimitExt4Enqueue used add

end Autoprize
