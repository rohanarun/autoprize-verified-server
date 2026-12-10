namespace Autoprize

def PO1SupplyHsmNonExport5KeyValid (activeEpoch tokEpoch : Nat) : Bool :=
  decide (tokEpoch = activeEpoch ∨ tokEpoch + 1 = activeEpoch)

def Statement : Prop :=
  ∀ e : Nat, PO1SupplyHsmNonExport5KeyValid (e + 1) e = true ∧ PO1SupplyHsmNonExport5KeyValid (e + 1) (e + 1) = true

end Autoprize
