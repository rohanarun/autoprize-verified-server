namespace Autoprize

def PO1SupplySbomDagAcyclic5KeyValid (activeEpoch tokEpoch : Nat) : Bool :=
  decide (tokEpoch = activeEpoch ∨ tokEpoch + 1 = activeEpoch)

def Statement : Prop :=
  ∀ e : Nat, PO1SupplySbomDagAcyclic5KeyValid (e + 1) e = true ∧ PO1SupplySbomDagAcyclic5KeyValid (e + 1) (e + 1) = true

end Autoprize
