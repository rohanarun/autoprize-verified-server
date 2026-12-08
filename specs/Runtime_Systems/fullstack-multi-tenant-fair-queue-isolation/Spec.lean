namespace Autoprize

inductive FqOp where
  | enqA
  | deqA
  | enqB
  | deqB

structure FqState where
  capA : Nat
  capB : Nat
  qA   : Nat
  qB   : Nat

def stepFq (s : FqState) : FqOp -> FqState
  | .enqA => if s.qA < s.capA then { s with qA := s.qA + 1 } else s
  | .deqA => if 0 < s.qA then { s with qA := s.qA - 1 } else s
  | .enqB => if s.qB < s.capB then { s with qB := s.qB + 1 } else s
  | .deqB => if 0 < s.qB then { s with qB := s.qB - 1 } else s

def runFq (ops : List FqOp) (s : FqState) : FqState :=
  ops.foldl stepFq s

def isOnlyA : List FqOp -> Prop
  | [] => True
  | .enqA :: rest => isOnlyA rest
  | .deqA :: rest => isOnlyA rest
  | _ :: _ => False

def Statement : Prop :=
  (∀ (capA capB : Nat) (ops : List FqOp),
    let sf := runFq ops { capA := capA, capB := capB, qA := 0, qB := 0 }
    sf.qA ≤ capA ∧ sf.qB ≤ capB) ∧
  (∀ (s : FqState) (ops : List FqOp),
    isOnlyA ops ->
    (runFq ops s).qB = s.qB)

end Autoprize
