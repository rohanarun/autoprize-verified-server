namespace Autoprize

def PO1SupplySlsaBuilderId5KeyValid (activeEpoch tokEpoch : Nat) : Bool :=
  decide (tokEpoch = activeEpoch ∨ tokEpoch + 1 = activeEpoch)

def Statement : Prop :=
  ∀ e : Nat, PO1SupplySlsaBuilderId5KeyValid (e + 1) e = true ∧ PO1SupplySlsaBuilderId5KeyValid (e + 1) (e + 1) = true

end Autoprize
