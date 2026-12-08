namespace Autoprize

structure SenderCfg where
  mss : Nat
  maxWin : Nat
  availData : Nat
  inFlight : Nat
  overrideTimer : Bool
  deriving DecidableEq, Repr

def canSendSegment (cfg : SenderCfg) (segLen : Nat) : Prop :=
  0 < segLen ∧
  segLen ≤ cfg.availData ∧
  (cfg.mss ≤ segLen ∨
   cfg.maxWin ≤ 2 * segLen ∨
   (cfg.inFlight = 0 ∧ segLen = cfg.availData) ∨
   cfg.overrideTimer = true)

def isTinySegment (cfg : SenderCfg) (segLen : Nat) : Prop :=
  segLen < cfg.mss ∧ 2 * segLen < cfg.maxWin

def Statement : Prop :=
  ∀ (cfg : SenderCfg) (segLen : Nat),
    canSendSegment cfg segLen →
    0 < cfg.inFlight →
    cfg.overrideTimer = false →
    ¬ isTinySegment cfg segLen

end Autoprize