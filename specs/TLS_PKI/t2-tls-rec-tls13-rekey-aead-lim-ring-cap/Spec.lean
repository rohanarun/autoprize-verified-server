namespace Autoprize

def PTls13RekeyAeadLim4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 32768 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 32768 →
    PTls13RekeyAeadLim4Enqueue used add ≤ 32768 ∧ used ≤ PTls13RekeyAeadLim4Enqueue used add

end Autoprize
