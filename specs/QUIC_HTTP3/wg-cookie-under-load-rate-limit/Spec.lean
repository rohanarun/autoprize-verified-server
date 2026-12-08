namespace Autoprize

structure WgLoadState where
  loadThreshold : Nat
  pendingLoad : Nat
  dhAdmitted : Nat
  unverifiedUnderLoad : Nat
  deriving DecidableEq, Repr

inductive WgLoadStep : WgLoadState → WgLoadState → Prop where
  | admitNormal (s : WgLoadState) (hLow : s.pendingLoad < s.loadThreshold) :
      WgLoadStep s { s with pendingLoad := s.pendingLoad + 1, dhAdmitted := s.dhAdmitted + 1 }
  | admitUnderLoad (s : WgLoadState) (mac2Valid : Bool)
      (hHigh : s.loadThreshold ≤ s.pendingLoad)
      (hMac2 : mac2Valid = true) :
      WgLoadStep s { s with pendingLoad := s.pendingLoad + 1, dhAdmitted := s.dhAdmitted + 1 }
  | completeHandshake (s : WgLoadState) (hPos : 0 < s.pendingLoad) :
      WgLoadStep s { s with pendingLoad := s.pendingLoad - 1 }

inductive WgLoadReach : WgLoadState → WgLoadState → Prop where
  | refl (s : WgLoadState) : WgLoadReach s s
  | step {s1 s2 s3 : WgLoadState} : WgLoadStep s1 s2 → WgLoadReach s2 s3 → WgLoadReach s1 s3

def Statement : Prop :=
  ∀ (thresh : Nat) (s : WgLoadState),
    WgLoadReach { loadThreshold := thresh, pendingLoad := 0, dhAdmitted := 0, unverifiedUnderLoad := 0 } s →
    s.unverifiedUnderLoad = 0 ∧ s.pendingLoad ≤ s.dhAdmitted

end Autoprize