namespace Autoprize

structure Frag where
  off : Nat
  len : Nat
  deriving DecidableEq, Repr

def fragCovers (i : Nat) (f : Frag) : Prop :=
  f.off ≤ i ∧ i < f.off + f.len

def contiguousFrom (start : Nat) : List Frag → Prop
  | [] => True
  | f :: fs => f.off = start ∧ 0 < f.len ∧ contiguousFrom (start + f.len) fs

def sumLens : List Frag → Nat
  | [] => 0
  | f :: fs => f.len + sumLens fs

def coverCount (i : Nat) : List Frag → Nat
  | [] => 0
  | f :: fs => (if f.off ≤ i ∧ i < f.off + f.len then 1 else 0) + coverCount i fs

def Statement : Prop :=
  ∀ (fs : List Frag) (start i : Nat),
    contiguousFrom start fs →
    (start ≤ i ∧ i < start + sumLens fs → coverCount i fs = 1) ∧
    (i < start ∨ start + sumLens fs ≤ i → coverCount i fs = 0)

end Autoprize