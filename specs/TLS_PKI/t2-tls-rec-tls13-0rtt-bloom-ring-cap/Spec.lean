namespace Autoprize

def PTls130rttBloom4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 8192 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 8192 →
    PTls130rttBloom4Enqueue used add ≤ 8192 ∧ used ≤ PTls130rttBloom4Enqueue used add

end Autoprize
