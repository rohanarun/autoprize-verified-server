namespace Autoprize

structure AckRange where
  lo : Nat
  hi : Nat
  deriving DecidableEq

def inRange (pn : Nat) (r : AckRange) : Prop :=
  r.lo ≤ pn ∧ pn ≤ r.hi

/-- Strictly descending valid ranges bounded above by `upper`. -/
def validAckRanges : Nat -> List AckRange -> Prop
  | _, [] => True
  | upper, r :: rest =>
      r.lo ≤ r.hi ∧ r.hi ≤ upper ∧
      (r.lo = 0 -> rest = []) ∧
      (r.lo > 0 -> validAckRanges (r.lo - 1) rest)

def Statement : Prop :=
  ∀ upper rs, validAckRanges upper rs ->
    (∀ r ∈ rs, r.lo ≤ r.hi ∧ r.hi ≤ upper) ∧
    (∀ i j (hi : i < rs.length) (hj : j < rs.length),
      i < j -> ∀ pn, inRange pn (rs[i]'hi) -> ¬ inRange pn (rs[j]'hj))

end Autoprize
