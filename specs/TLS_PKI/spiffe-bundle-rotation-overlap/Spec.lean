namespace Autoprize

def bundleVerifies (bundle : List Nat) (signerKey : Nat) : Bool :=
  bundle.contains signerKey

def Statement : Prop :=
  ∀ (kOld kNew : Nat),
    bundleVerifies [kNew, kOld] kOld = true ∧
    bundleVerifies [kNew, kOld] kNew = true ∧
    bundleVerifies [kNew] kNew = true ∧
    (kOld ≠ kNew → bundleVerifies [kNew] kOld = false)

end Autoprize
