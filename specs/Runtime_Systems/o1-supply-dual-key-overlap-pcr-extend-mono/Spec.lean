namespace Autoprize

def PO1SupplyDualKeyOverlap9ExtendN : Nat → Nat → Nat
  | 0, c => c
  | k + 1, c => PO1SupplyDualKeyOverlap9ExtendN k (c + 1)

def Statement : Prop :=
  ∀ k c : Nat, PO1SupplyDualKeyOverlap9ExtendN k c = c + k

end Autoprize
