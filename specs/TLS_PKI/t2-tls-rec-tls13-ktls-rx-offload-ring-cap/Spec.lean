namespace Autoprize

def PTls13KtlsRxOffload4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 16384 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 16384 →
    PTls13KtlsRxOffload4Enqueue used add ≤ 16384 ∧ used ≤ PTls13KtlsRxOffload4Enqueue used add

end Autoprize
