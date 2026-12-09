namespace Autoprize

def PH2InitWindowDelta7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PH2InitWindowDelta7Pick l1 l2 ≤ l1 ∧ PH2InitWindowDelta7Pick l1 l2 ≤ l2 ∧
    (PH2InitWindowDelta7Pick l1 l2 = l1 ∨ PH2InitWindowDelta7Pick l1 l2 = l2)

end Autoprize
