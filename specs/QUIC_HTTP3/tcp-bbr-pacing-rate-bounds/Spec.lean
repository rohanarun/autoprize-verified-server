namespace Autoprize

inductive BbrPhase where
  | drain
  | cruise
  | probeBw
  deriving DecidableEq, Repr

def gainNum : BbrPhase → Nat
  | .drain => 3
  | .cruise => 4
  | .probeBw => 5

def pacingRate (phase : BbrPhase) (bw : Nat) : Nat :=
  (bw * gainNum phase) / 4

def Statement : Prop :=
  (∀ (p : BbrPhase) (bw1 bw2 : Nat), bw1 ≤ bw2 → pacingRate p bw1 ≤ pacingRate p bw2) ∧
  (∀ bw : Nat, pacingRate .drain bw ≤ pacingRate .cruise bw ∧ pacingRate .cruise bw = bw ∧ bw ≤ pacingRate .probeBw bw) ∧
  (∀ bw : Nat, 4 * pacingRate .probeBw bw ≤ 5 * bw)

end Autoprize