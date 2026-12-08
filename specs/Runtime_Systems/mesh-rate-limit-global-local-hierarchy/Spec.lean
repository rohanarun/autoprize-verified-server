namespace Autoprize

structure DualLimit where
  localCap : Nat
  globalCap : Nat
  localRem : Nat
  globalRem : Nat
  admitted : Nat
  deriving DecidableEq, Repr

inductive DualStep : DualLimit → DualLimit → Prop where
  | admitReq (s : DualLimit) (hL : 0 < s.localRem) (hG : 0 < s.globalRem) :
      DualStep s {
        s with
        localRem := s.localRem - 1
        globalRem := s.globalRem - 1
        admitted := s.admitted + 1
      }

inductive DualReach : DualLimit → DualLimit → Prop where
  | refl (s : DualLimit) : DualReach s s
  | step {s1 s2 s3 : DualLimit} : DualStep s1 s2 → DualReach s2 s3 → DualReach s1 s3

def Statement : Prop :=
  ∀ (lCap gCap : Nat) (s : DualLimit),
    DualReach { localCap := lCap, globalCap := gCap, localRem := lCap, globalRem := gCap, admitted := 0 } s →
    s.admitted ≤ min lCap gCap ∧ s.admitted + s.localRem = lCap ∧ s.admitted + s.globalRem = gCap

end Autoprize