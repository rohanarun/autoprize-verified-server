namespace Autoprize

structure RegInterval where
  umin : Nat
  umax : Nat
  deriving DecidableEq, Repr

def inInterval (v : Nat) (iv : RegInterval) : Prop :=
  iv.umin ≤ v ∧ v ≤ iv.umax

def addIntervals (a b : RegInterval) : RegInterval :=
  { umin := a.umin + b.umin, umax := a.umax + b.umax }

def clampUpper (a : RegInterval) (cap : Nat) : RegInterval :=
  { umin := min a.umin cap, umax := min a.umax cap }

def Statement : Prop :=
  (∀ (x y : Nat) (a b : RegInterval),
    inInterval x a → inInterval y b → inInterval (x + y) (addIntervals a b)) ∧
  (∀ (x cap : Nat) (a : RegInterval),
    inInterval x a → inInterval (min x cap) (clampUpper a cap))

end Autoprize