namespace Autoprize

def PQuicVarintEnc7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicVarintEnc7Pick l1 l2 ≤ l1 ∧ PQuicVarintEnc7Pick l1 l2 ≤ l2 ∧
    (PQuicVarintEnc7Pick l1 l2 = l1 ∨ PQuicVarintEnc7Pick l1 l2 = l2)

end Autoprize
