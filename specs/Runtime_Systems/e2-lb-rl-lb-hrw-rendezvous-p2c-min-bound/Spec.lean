namespace Autoprize

def PLbHrwRendezvous7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PLbHrwRendezvous7Pick l1 l2 ≤ l1 ∧ PLbHrwRendezvous7Pick l1 l2 ≤ l2 ∧
    (PLbHrwRendezvous7Pick l1 l2 = l1 ∨ PLbHrwRendezvous7Pick l1 l2 = l2)

end Autoprize
