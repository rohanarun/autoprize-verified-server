namespace Autoprize

def PQuicKeyPhaseBit7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicKeyPhaseBit7Pick l1 l2 ≤ l1 ∧ PQuicKeyPhaseBit7Pick l1 l2 ≤ l2 ∧
    (PQuicKeyPhaseBit7Pick l1 l2 = l1 ∨ PQuicKeyPhaseBit7Pick l1 l2 = l2)

end Autoprize
