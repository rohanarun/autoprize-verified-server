namespace Autoprize

def PO1SupplyReproBuildEq9ExtendN : Nat → Nat → Nat
  | 0, c => c
  | k + 1, c => PO1SupplyReproBuildEq9ExtendN k (c + 1)

def Statement : Prop :=
  ∀ k c : Nat, PO1SupplyReproBuildEq9ExtendN k c = c + k

end Autoprize
