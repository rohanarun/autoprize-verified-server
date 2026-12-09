namespace Autoprize

def PQuicCryptoOffset7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicCryptoOffset7Pick l1 l2 ≤ l1 ∧ PQuicCryptoOffset7Pick l1 l2 ≤ l2 ∧
    (PQuicCryptoOffset7Pick l1 l2 = l1 ∨ PQuicCryptoOffset7Pick l1 l2 = l2)

end Autoprize
