namespace Autoprize

structure HpkeCtx where
  seq : Nat
  log : List Nat

inductive HpkeStep (maxSeq : Nat) : HpkeCtx → HpkeCtx → Prop where
  | seal (c : HpkeCtx) (h : c.seq < maxSeq) :
      HpkeStep maxSeq c { seq := c.seq + 1, log := c.seq :: c.log }

inductive HpkeReach (maxSeq : Nat) : HpkeCtx → Prop where
  | init : HpkeReach maxSeq { seq := 0, log := [] }
  | step {c1 c2} : HpkeReach maxSeq c1 → HpkeStep maxSeq c1 c2 → HpkeReach maxSeq c2

def strictlyDecreasing : List Nat → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => b < a ∧ strictlyDecreasing (b :: rest)

def Statement : Prop :=
  ∀ (maxSeq : Nat) (c : HpkeCtx),
    HpkeReach maxSeq c →
    c.seq ≤ maxSeq ∧
    strictlyDecreasing c.log ∧
    (∀ s ∈ c.log, s < c.seq)

end Autoprize