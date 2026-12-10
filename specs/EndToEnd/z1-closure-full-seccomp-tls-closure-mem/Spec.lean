namespace Autoprize

def PZ1ClosureFullSeccompTls2TotalRam (q1 q2 q3 q4 : Nat) : Nat := q1 + q2 + q3 + q4

def Statement : Prop :=
  ∀ q1 q2 q3 q4 cap : Nat, q1 ≤ cap → q2 ≤ cap → q3 ≤ cap → q4 ≤ cap →
    PZ1ClosureFullSeccompTls2TotalRam q1 q2 q3 q4 ≤ 4 * cap

end Autoprize
