namespace Autoprize

inductive LeakyOp where
  | arrive (k : Nat)
  | drain (d : Nat)

structure LeakyState where
  cap      : Nat
  depth    : Nat
  accepted : Nat
  drained  : Nat

def stepLeaky (s : LeakyState) : LeakyOp -> LeakyState
  | .arrive k =>
      if s.depth + k ≤ s.cap then
        { s with depth := s.depth + k, accepted := s.accepted + k }
      else
        s
  | .drain d =>
      let out := Nat.min d s.depth
      { s with depth := s.depth - out, drained := s.drained + out }

def runLeaky (ops : List LeakyOp) (s : LeakyState) : LeakyState :=
  ops.foldl stepLeaky s

def Statement : Prop :=
  ∀ (cap init : Nat) (ops : List LeakyOp),
    init ≤ cap ->
    let s0 : LeakyState := { cap := cap, depth := init, accepted := 0, drained := 0 }
    let sf := runLeaky ops s0
    sf.depth ≤ cap ∧ sf.depth + sf.drained = init + sf.accepted

end Autoprize
