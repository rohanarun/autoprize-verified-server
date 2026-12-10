namespace Autoprize

def PO1SupplySbomDagAcyclic9ExtendN : Nat → Nat → Nat
  | 0, c => c
  | k + 1, c => PO1SupplySbomDagAcyclic9ExtendN k (c + 1)

def Statement : Prop :=
  ∀ k c : Nat, PO1SupplySbomDagAcyclic9ExtendN k c = c + k

end Autoprize
