namespace Autoprize

def PH2PaddingLen7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PH2PaddingLen7Pick l1 l2 ≤ l1 ∧ PH2PaddingLen7Pick l1 l2 ≤ l2 ∧
    (PH2PaddingLen7Pick l1 l2 = l1 ∨ PH2PaddingLen7Pick l1 l2 = l2)

end Autoprize
