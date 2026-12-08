namespace Autoprize

structure AckRange where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

def inRange (pn : Nat) (r : AckRange) : Prop :=
  r.lo ≤ pn ∧ pn ≤ r.hi

def inRanges (pn : Nat) : List AckRange → Prop
  | [] => False
  | r :: rs => inRange pn r ∨ inRanges pn rs

def validRanges : List AckRange → Prop
  | [] => True
  | [r] => r.lo ≤ r.hi
  | r1 :: r2 :: rs => r1.lo ≤ r1.hi ∧ r1.hi + 1 < r2.lo ∧ validRanges (r2 :: rs)

def insertPn (pn : Nat) : List AckRange → List AckRange
  | [] => [{ lo := pn, hi := pn }]
  | r :: rs =>
    if pn + 1 < r.lo then
      { lo := pn, hi := pn } :: r :: rs
    else if pn + 1 = r.lo then
      { lo := pn, hi := r.hi } :: rs
    else if pn ≤ r.hi then
      r :: rs
    else if pn = r.hi + 1 then
      match rs with
      | [] => [{ lo := r.lo, hi := pn }]
      | r2 :: rest =>
        if pn + 1 = r2.lo then
          { lo := r.lo, hi := r2.hi } :: rest
        else
          { lo := r.lo, hi := pn } :: r2 :: rest
    else
      r :: insertPn pn rs

def Statement : Prop :=
  ∀ (rs : List AckRange) (pn : Nat),
    validRanges rs →
    validRanges (insertPn pn rs) ∧
    (∀ x : Nat, inRanges x (insertPn pn rs) ↔ x = pn ∨ inRanges x rs)

end Autoprize