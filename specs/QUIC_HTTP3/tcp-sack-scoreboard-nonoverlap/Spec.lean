namespace Autoprize

structure SackBlock where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

def inBlock (x : Nat) (b : SackBlock) : Prop :=
  b.lo ≤ x ∧ x < b.hi

def inScoreboard (x : Nat) : List SackBlock → Prop
  | [] => False
  | b :: bs => inBlock x b ∨ inScoreboard x bs

def validScoreboard : List SackBlock → Prop
  | [] => True
  | [b] => b.lo < b.hi
  | b1 :: b2 :: bs => b1.lo < b1.hi ∧ b1.hi < b2.lo ∧ validScoreboard (b2 :: bs)

def insertBlock (blk : SackBlock) : List SackBlock → List SackBlock
  | [] => [blk]
  | b :: bs =>
    if blk.hi < b.lo then
      blk :: b :: bs
    else if b.hi < blk.lo then
      b :: insertBlock blk bs
    else
      insertBlock { lo := min blk.lo b.lo, hi := max blk.hi b.hi } bs

def Statement : Prop :=
  ∀ (sb : List SackBlock) (blk : SackBlock),
    validScoreboard sb →
    blk.lo < blk.hi →
    validScoreboard (insertBlock blk sb) ∧
    (∀ x : Nat, inScoreboard x (insertBlock blk sb) ↔ inBlock x blk ∨ inScoreboard x sb)

end Autoprize