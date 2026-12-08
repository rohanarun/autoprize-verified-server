namespace Autoprize

structure XdpFrame where
  headroom : Nat
  pktLen : Nat
  deriving DecidableEq, Repr

inductive AdjustStep : XdpFrame → XdpFrame → Prop where
  | prependHeader (f : XdpFrame) (k : Nat) (h : k ≤ f.headroom) :
      AdjustStep f { headroom := f.headroom - k, pktLen := f.pktLen + k }
  | stripHeader (f : XdpFrame) (k : Nat) (h : k ≤ f.pktLen) :
      AdjustStep f { headroom := f.headroom + k, pktLen := f.pktLen - k }

inductive AdjustReach : XdpFrame → XdpFrame → Prop where
  | refl (f : XdpFrame) : AdjustReach f f
  | step {f1 f2 f3 : XdpFrame} : AdjustStep f1 f2 → AdjustReach f2 f3 → AdjustReach f1 f3

def Statement : Prop :=
  ∀ f0 f1 : XdpFrame,
    AdjustReach f0 f1 →
    f1.headroom + f1.pktLen = f0.headroom + f0.pktLen

end Autoprize