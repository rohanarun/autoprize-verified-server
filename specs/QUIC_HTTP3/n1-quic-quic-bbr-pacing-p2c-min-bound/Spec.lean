namespace Autoprize

def PQuicBbrPacing7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicBbrPacing7Pick l1 l2 ≤ l1 ∧ PQuicBbrPacing7Pick l1 l2 ≤ l2 ∧
    (PQuicBbrPacing7Pick l1 l2 = l1 ∨ PQuicBbrPacing7Pick l1 l2 = l2)

end Autoprize
