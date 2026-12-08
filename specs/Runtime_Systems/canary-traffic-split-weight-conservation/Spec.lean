namespace Autoprize

structure SplitWeights where
  stableW : Nat
  canaryW : Nat
  reserveW : Nat
  deriving DecidableEq, Repr

def totalWeight (w : SplitWeights) : Nat :=
  w.stableW + w.canaryW + w.reserveW

inductive SplitStep : SplitWeights → SplitWeights → Prop where
  | shiftToCanary (w : SplitWeights) (d : Nat) (h : d ≤ w.stableW) :
      SplitStep w { w with stableW := w.stableW - d, canaryW := w.canaryW + d }
  | shiftToStable (w : SplitWeights) (d : Nat) (h : d ≤ w.canaryW) :
      SplitStep w { w with stableW := w.stableW + d, canaryW := w.canaryW - d }
  | rollbackAll (w : SplitWeights) :
      SplitStep w { w with stableW := w.stableW + w.canaryW, canaryW := 0 }

inductive SplitReach : SplitWeights → SplitWeights → Prop where
  | refl (w : SplitWeights) : SplitReach w w
  | step {w1 w2 w3 : SplitWeights} : SplitStep w1 w2 → SplitReach w2 w3 → SplitReach w1 w3

def Statement : Prop :=
  ∀ w0 w1 : SplitWeights,
    SplitReach w0 w1 →
    totalWeight w1 = totalWeight w0 ∧ w1.reserveW = w0.reserveW

end Autoprize