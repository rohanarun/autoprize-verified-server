namespace Autoprize

structure HistState where
  le       : Nat
  finCount : Nat
  infCount : Nat
  obsSum   : Nat

def stepHist (s : HistState) (v : Nat) : HistState :=
  { s with
      finCount := if v ≤ s.le then s.finCount + 1 else s.finCount
      infCount := s.infCount + 1
      obsSum := s.obsSum + v }

def sumVals : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumVals xs

def runHist (le : Nat) (vs : List Nat) : HistState :=
  vs.foldl stepHist { le := le, finCount := 0, infCount := 0, obsSum := 0 }

def Statement : Prop :=
  ∀ (le : Nat) (vs : List Nat),
    let sf := runHist le vs
    sf.infCount = vs.length ∧ sf.obsSum = sumVals vs ∧ sf.finCount ≤ sf.infCount

end Autoprize
