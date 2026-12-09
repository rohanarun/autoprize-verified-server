namespace Autoprize

def PTls13ZeroCopyRing4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 16384 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 16384 →
    PTls13ZeroCopyRing4Enqueue used add ≤ 16384 ∧ used ≤ PTls13ZeroCopyRing4Enqueue used add

end Autoprize
