namespace Autoprize

structure HopSpec where
  hopNow : Nat
  hopTimeout : Nat
  deriving DecidableEq, Repr

def stepDeadline (curDeadline : Nat) (h : HopSpec) : Nat :=
  Nat.min curDeadline (h.hopNow + h.hopTimeout)

def propagateDeadline (rootDeadline : Nat) (hops : List HopSpec) : Nat :=
  hops.foldl stepDeadline rootDeadline

def Statement : Prop :=
  (∀ (root : Nat) (hops : List HopSpec),
    propagateDeadline root hops <= root) ∧
  (∀ (root now : Nat) (hops : List HopSpec),
    root <= now → propagateDeadline root hops <= now)

end Autoprize
