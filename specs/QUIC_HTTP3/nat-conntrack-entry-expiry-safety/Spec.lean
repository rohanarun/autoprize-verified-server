namespace Autoprize

structure CtEntry where
  flowId : Nat
  lastSeen : Nat
  timeout : Nat
  deriving DecidableEq, Repr

def isActiveCt (now : Nat) (e : CtEntry) : Bool :=
  decide (now < e.lastSeen + e.timeout)

def gcTable (now : Nat) (tbl : List CtEntry) : List CtEntry :=
  tbl.filter (isActiveCt now)

def Statement : Prop :=
  ∀ (now : Nat) (tbl : List CtEntry),
    (∀ e : CtEntry, e ∈ gcTable now tbl ↔ e ∈ tbl ∧ now < e.lastSeen + e.timeout) ∧
    gcTable now (gcTable now tbl) = gcTable now tbl

end Autoprize