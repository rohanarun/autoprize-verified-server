namespace Autoprize

def PMpscQueueFifo8WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PMpscQueueFifo8WriteEnd v % 2 = 0 ∧ v < PMpscQueueFifo8WriteEnd v

end Autoprize
