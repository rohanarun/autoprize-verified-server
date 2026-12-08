namespace Autoprize

inductive CanaryOp where
  | promote (delta : Nat)
  | recordError

structure CanaryState where
  maxErrors    : Nat
  canaryWeight : Nat
  canaryErrors : Nat

def stepCanary (s : CanaryState) : CanaryOp -> CanaryState
  | .promote d =>
      if s.canaryErrors < s.maxErrors then
        { s with canaryWeight := Nat.min 100 (s.canaryWeight + d) }
      else
        { s with canaryWeight := 0 }
  | .recordError =>
      let ne := s.canaryErrors + 1
      if s.maxErrors ≤ ne then
        { s with canaryErrors := ne, canaryWeight := 0 }
      else
        { s with canaryErrors := ne }

def runCanary (maxErrors : Nat) (ops : List CanaryOp) : CanaryState :=
  ops.foldl stepCanary { maxErrors := maxErrors, canaryWeight := 0, canaryErrors := 0 }

def Statement : Prop :=
  ∀ (maxErrors : Nat) (ops : List CanaryOp),
    let sf := runCanary maxErrors ops
    sf.canaryWeight ≤ 100 ∧
    (maxErrors ≤ sf.canaryErrors -> sf.canaryWeight = 0)

end Autoprize
