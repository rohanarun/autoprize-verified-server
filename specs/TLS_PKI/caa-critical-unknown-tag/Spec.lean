namespace Autoprize

structure RawCAARec where
  flags : Nat
  knownTag : Bool
  authorizesCA : Option Nat
  deriving DecidableEq, Repr

def isUnknownCritical (r : RawCAARec) : Bool :=
  decide (128 <= r.flags) && !r.knownTag

def caaEvaluate (ca : Nat) (rrs : List RawCAARec) : Bool :=
  if rrs.any isUnknownCritical then false
  else rrs.any (fun r => r.knownTag && r.authorizesCA == some ca)

def Statement : Prop :=
  (∀ (ca : Nat) (r1 r2 : List RawCAARec) (bad : RawCAARec),
    128 <= bad.flags → bad.knownTag = false →
    caaEvaluate ca (r1 ++ bad :: r2) = false) ∧
  (∀ (ca : Nat) (rrs : List RawCAARec),
    caaEvaluate ca rrs = true → ∀ r, r ∈ rrs → 128 <= r.flags → r.knownTag = true)

end Autoprize
