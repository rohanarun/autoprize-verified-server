namespace Autoprize

def PLbRingHash6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 16

def Statement : Prop :=
  ∀ cwnd : Nat, 16 ≤ PLbRingHash6OnLoss cwnd

end Autoprize
