namespace Autoprize

structure HopBudget where
  elapsed : Nat
  hopCap  : Nat

def stepDeadline (budget : Nat) (h : HopBudget) : Nat :=
  Nat.min (budget - h.elapsed) h.hopCap

def runDeadlines (initBudget : Nat) (hops : List HopBudget) : Nat :=
  hops.foldl stepDeadline initBudget

def Statement : Prop :=
  ∀ (initBudget : Nat) (hops : List HopBudget),
    runDeadlines initBudget hops ≤ initBudget ∧
    ∀ h, h ∈ hops -> runDeadlines initBudget hops ≤ h.hopCap

end Autoprize
