namespace Autoprize

def PO1SupplySecretLeaseTtl5KeyValid (activeEpoch tokEpoch : Nat) : Bool :=
  decide (tokEpoch = activeEpoch ∨ tokEpoch + 1 = activeEpoch)

def Statement : Prop :=
  ∀ e : Nat, PO1SupplySecretLeaseTtl5KeyValid (e + 1) e = true ∧ PO1SupplySecretLeaseTtl5KeyValid (e + 1) (e + 1) = true

end Autoprize
