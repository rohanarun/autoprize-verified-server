namespace Autoprize

inductive TenantId where
  | A
  | B

structure QuotaState where
  globalCap  : Nat
  capA       : Nat
  capB       : Nat
  globalUsed : Nat
  usedA      : Nat
  usedB      : Nat

def stepQuota (s : QuotaState) (req : TenantId × Nat) : QuotaState :=
  match req with
  | (.A, c) =>
      if s.globalUsed + c ≤ s.globalCap && s.usedA + c ≤ s.capA then
        { s with globalUsed := s.globalUsed + c, usedA := s.usedA + c }
      else s
  | (.B, c) =>
      if s.globalUsed + c ≤ s.globalCap && s.usedB + c ≤ s.capB then
        { s with globalUsed := s.globalUsed + c, usedB := s.usedB + c }
      else s

def runQuota (reqs : List (TenantId × Nat)) (s : QuotaState) : QuotaState :=
  reqs.foldl stepQuota s

def Statement : Prop :=
  ∀ (gCap cA cB : Nat) (reqs : List (TenantId × Nat)),
    let s0 : QuotaState :=
      { globalCap := gCap, capA := cA, capB := cB, globalUsed := 0, usedA := 0, usedB := 0 }
    let sf := runQuota reqs s0
    sf.globalUsed ≤ gCap ∧ sf.usedA ≤ cA ∧ sf.usedB ≤ cB ∧ sf.usedA + sf.usedB = sf.globalUsed

end Autoprize
