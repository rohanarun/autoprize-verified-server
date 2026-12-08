namespace Autoprize

inductive BucketOp where
  | refill (n : Nat)
  | consume (c : Nat)

structure BucketState where
  cap      : Nat
  tokens   : Nat
  refilled : Nat
  consumed : Nat

def stepBucket (s : BucketState) : BucketOp -> BucketState
  | .refill n =>
      let nextTok := Nat.min s.cap (s.tokens + n)
      { s with tokens := nextTok, refilled := s.refilled + n }
  | .consume c =>
      if c ≤ s.tokens then
        { s with tokens := s.tokens - c, consumed := s.consumed + c }
      else
        s

def runBucket (ops : List BucketOp) (s : BucketState) : BucketState :=
  ops.foldl stepBucket s

def Statement : Prop :=
  ∀ (cap init : Nat) (ops : List BucketOp),
    init ≤ cap ->
    let s0 : BucketState := { cap := cap, tokens := init, refilled := 0, consumed := 0 }
    let sf := runBucket ops s0
    sf.tokens ≤ cap ∧ sf.tokens + sf.consumed ≤ init + sf.refilled

end Autoprize
