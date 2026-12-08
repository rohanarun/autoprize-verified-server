namespace Autoprize

def splitRecords (maxFrag : Nat) (h : 0 < maxFrag) : List Nat -> List (List Nat)
  | [] => []
  | x :: xs =>
      (x :: xs).take maxFrag :: splitRecords maxFrag h ((x :: xs).drop maxFrag)
termination_by l => l.length
decreasing_by
  simp_wf
  omega

def Statement : Prop :=
  ∀ (maxFrag : Nat) (h : 0 < maxFrag) (xs : List Nat),
    (splitRecords maxFrag h xs).flatten = xs ∧
    (∀ f ∈ splitRecords maxFrag h xs, 0 < f.length ∧ f.length ≤ maxFrag)

end Autoprize
