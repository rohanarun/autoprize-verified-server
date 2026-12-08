namespace Autoprize

structure HedgeState where
  maxHedges : Nat
  launched : Nat
  inFlight : Nat
  delivered : Nat
  deriving DecidableEq, Repr

inductive HedgeStep : HedgeState → HedgeState → Prop where
  | launchHedge (s : HedgeState)
      (hUndeliv : s.delivered = 0)
      (hCap : s.launched < s.maxHedges) :
      HedgeStep s { s with launched := s.launched + 1, inFlight := s.inFlight + 1 }
  | hedgeFail (s : HedgeState) (hFly : 0 < s.inFlight) :
      HedgeStep s { s with inFlight := s.inFlight - 1 }
  | firstSuccess (s : HedgeState)
      (hUndeliv : s.delivered = 0)
      (hFly : 0 < s.inFlight) :
      HedgeStep s { s with inFlight := 0, delivered := 1 }

inductive HedgeReach : HedgeState → HedgeState → Prop where
  | refl (s : HedgeState) : HedgeReach s s
  | step {s1 s2 s3 : HedgeState} : HedgeStep s1 s2 → HedgeReach s2 s3 → HedgeReach s1 s3

def Statement : Prop :=
  ∀ (maxH : Nat) (s : HedgeState),
    HedgeReach { maxHedges := maxH, launched := 0, inFlight := 0, delivered := 0 } s →
    s.delivered ≤ 1 ∧ s.launched ≤ maxH ∧ s.inFlight ≤ s.launched ∧ (s.delivered = 1 → s.inFlight = 0)

end Autoprize