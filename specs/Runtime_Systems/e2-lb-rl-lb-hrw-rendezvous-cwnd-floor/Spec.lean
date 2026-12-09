namespace Autoprize

def PLbHrwRendezvous6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 8

def Statement : Prop :=
  ∀ cwnd : Nat, 8 ≤ PLbHrwRendezvous6OnLoss cwnd

end Autoprize
