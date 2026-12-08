namespace Autoprize

def ballotOf (n round pid : Nat) : Nat :=
  round * n + pid

def Statement : Prop :=
  ∀ (n r1 r2 p1 p2 : Nat),
    p1 < n →
    p2 < n →
    ballotOf n r1 p1 = ballotOf n r2 p2 →
    p1 = p2 ∧ r1 = r2

end Autoprize