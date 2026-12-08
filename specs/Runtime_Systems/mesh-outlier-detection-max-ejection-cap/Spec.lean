namespace Autoprize

structure OutlierState where
  totalHosts : Nat
  maxPct : Nat
  ejected : Nat
  deriving DecidableEq, Repr

inductive OutlierStep : OutlierState → OutlierState → Prop where
  | ejectHost (s : OutlierState) (hCap : (s.ejected + 1) * 100 ≤ s.totalHosts * s.maxPct) :
      OutlierStep s { s with ejected := s.ejected + 1 }
  | recoverHost (s : OutlierState) (hPos : 0 < s.ejected) :
      OutlierStep s { s with ejected := s.ejected - 1 }

inductive OutlierReach : OutlierState → OutlierState → Prop where
  | refl (s : OutlierState) : OutlierReach s s
  | step {s1 s2 s3 : OutlierState} : OutlierStep s1 s2 → OutlierReach s2 s3 → OutlierReach s1 s3

def Statement : Prop :=
  ∀ (total maxPct : Nat) (s : OutlierState),
    OutlierReach { totalHosts := total, maxPct := maxPct, ejected := 0 } s →
    s.ejected * 100 ≤ total * maxPct ∧
    (0 < total → maxPct < 100 → s.ejected < total)

end Autoprize