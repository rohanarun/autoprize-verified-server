namespace Autoprize

structure Summary where
  count  : Nat
  total  : Nat
  minVal : Nat
  maxVal : Nat

def stepSummary (s : Summary) (v : Nat) : Summary :=
  { count := s.count + 1
    total := s.total + v
    minVal := Nat.min s.minVal v
    maxVal := Nat.max s.maxVal v }

def runSummary (v0 : Nat) (vs : List Nat) : Summary :=
  vs.foldl stepSummary { count := 1, total := v0, minVal := v0, maxVal := v0 }

def Statement : Prop :=
  ∀ (v0 : Nat) (vs : List Nat),
    let sf := runSummary v0 vs
    sf.count * sf.minVal ≤ sf.total ∧ sf.total ≤ sf.count * sf.maxVal

end Autoprize
