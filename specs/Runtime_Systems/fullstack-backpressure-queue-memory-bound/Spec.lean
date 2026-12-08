namespace Autoprize

inductive BpOp where
  | enqueue (b : Nat)
  | dispatch (b : Nat)
  | finish (b : Nat)

structure BpState where
  maxMem    : Nat
  queuedMem : Nat
  activeMem : Nat

def stepBp (s : BpState) : BpOp -> BpState
  | .enqueue b =>
      if s.queuedMem + s.activeMem + b ≤ s.maxMem then
        { s with queuedMem := s.queuedMem + b }
      else s
  | .dispatch b =>
      if b ≤ s.queuedMem then
        { s with queuedMem := s.queuedMem - b, activeMem := s.activeMem + b }
      else s
  | .finish b =>
      if b ≤ s.activeMem then
        { s with activeMem := s.activeMem - b }
      else s

def runBp (maxMem : Nat) (ops : List BpOp) : BpState :=
  ops.foldl stepBp { maxMem := maxMem, queuedMem := 0, activeMem := 0 }

def Statement : Prop :=
  ∀ (maxMem : Nat) (ops : List BpOp),
    let sf := runBp maxMem ops
    sf.queuedMem + sf.activeMem ≤ maxMem

end Autoprize
