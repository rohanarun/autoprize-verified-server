namespace Autoprize

structure OrderedWh where
  nextSeq   : Nat
  delivered : List Nat

def stepOrderedWh (s : OrderedWh) (seq : Nat) : OrderedWh :=
  if seq = s.nextSeq then
    { nextSeq := s.nextSeq + 1, delivered := s.delivered ++ [seq] }
  else
    s

def runOrderedWh (seqs : List Nat) : OrderedWh :=
  seqs.foldl stepOrderedWh { nextSeq := 0, delivered := [] }

def strictlyInc : List Nat -> Prop
  | [] => True
  | [_] => True
  | x :: y :: rest => x < y ∧ strictlyInc (y :: rest)

def allLt (bound : Nat) : List Nat -> Prop
  | [] => True
  | x :: xs => x < bound ∧ allLt bound xs

def Statement : Prop :=
  ∀ (seqs : List Nat),
    let sf := runOrderedWh seqs
    sf.delivered.length = sf.nextSeq ∧
    strictlyInc sf.delivered ∧
    allLt sf.nextSeq sf.delivered

end Autoprize
