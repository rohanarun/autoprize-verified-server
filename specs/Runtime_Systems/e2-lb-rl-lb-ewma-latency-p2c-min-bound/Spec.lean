namespace Autoprize

def PLbEwmaLatency7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PLbEwmaLatency7Pick l1 l2 ≤ l1 ∧ PLbEwmaLatency7Pick l1 l2 ≤ l2 ∧
    (PLbEwmaLatency7Pick l1 l2 = l1 ∨ PLbEwmaLatency7Pick l1 l2 = l2)

end Autoprize
