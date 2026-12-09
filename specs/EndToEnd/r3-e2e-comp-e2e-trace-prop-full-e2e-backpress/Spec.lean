namespace Autoprize

def PE2eTracePropFull2TotalMem (q1 q2 q3 : Nat) : Nat := q1 + q2 + q3

def Statement : Prop :=
  ∀ q1 q2 q3 cap : Nat, q1 ≤ cap → q2 ≤ cap → q3 ≤ cap →
    PE2eTracePropFull2TotalMem q1 q2 q3 ≤ 3 * cap

end Autoprize
