namespace Autoprize

def PO1SupplyTufRootQuorum9ExtendN : Nat → Nat → Nat
  | 0, c => c
  | k + 1, c => PO1SupplyTufRootQuorum9ExtendN k (c + 1)

def Statement : Prop :=
  ∀ k c : Nat, PO1SupplyTufRootQuorum9ExtendN k c = c + k

end Autoprize
