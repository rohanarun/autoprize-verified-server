namespace Autoprize

structure IpFrag where
  off : Nat
  len : Nat
  deriving DecidableEq, Repr

def overlaps (a b : IpFrag) : Prop :=
  a.off < b.off + b.len ∧ b.off < a.off + a.len

def pairwiseDisjoint : List IpFrag → Prop
  | [] => True
  | f :: fs => (∀ g : IpFrag, g ∈ fs → ¬ overlaps f g) ∧ pairwiseDisjoint fs

inductive BufStep (maxSize : Nat) : List IpFrag → List IpFrag → Prop where
  | acceptFrag (buf : List IpFrag) (f : IpFrag)
      (hPos : 0 < f.len)
      (hBound : f.off + f.len ≤ maxSize)
      (hDisj : ∀ g : IpFrag, g ∈ buf → ¬ overlaps f g) :
      BufStep maxSize buf (f :: buf)

inductive BufReach (maxSize : Nat) : List IpFrag → List IpFrag → Prop where
  | refl (buf : List IpFrag) : BufReach maxSize buf buf
  | step {b1 b2 b3 : List IpFrag} : BufStep maxSize b1 b2 → BufReach maxSize b2 b3 → BufReach maxSize b1 b3

def Statement : Prop :=
  ∀ (maxSize : Nat) (buf : List IpFrag),
    BufReach maxSize [] buf →
    pairwiseDisjoint buf ∧
    (∀ f : IpFrag, f ∈ buf → 0 < f.len ∧ f.off + f.len ≤ maxSize)

end Autoprize