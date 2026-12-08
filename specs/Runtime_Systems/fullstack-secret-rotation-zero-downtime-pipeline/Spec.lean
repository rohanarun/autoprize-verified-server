namespace Autoprize

def verifyKey (activeKey oldKey cutoverTs now kid : Nat) : Bool :=
  decide (kid = activeKey) || (decide (now < cutoverTs) && decide (kid = oldKey))

def verifyAllLayers (activeKey oldKey cutoverTs now tlsKid jwtKid whKid : Nat) : Bool :=
  verifyKey activeKey oldKey cutoverTs now tlsKid &&
  verifyKey activeKey oldKey cutoverTs now jwtKid &&
  verifyKey activeKey oldKey cutoverTs now whKid

def Statement : Prop :=
  ∀ (activeKey oldKey cutoverTs now : Nat),
    verifyAllLayers activeKey oldKey cutoverTs now activeKey activeKey activeKey = true ∧
    (now < cutoverTs ->
      verifyAllLayers activeKey oldKey cutoverTs now oldKey oldKey oldKey = true) ∧
    (cutoverTs ≤ now -> oldKey ≠ activeKey ->
      verifyAllLayers activeKey oldKey cutoverTs now oldKey activeKey activeKey = false ∧
      verifyAllLayers activeKey oldKey cutoverTs now activeKey oldKey activeKey = false ∧
      verifyAllLayers activeKey oldKey cutoverTs now activeKey activeKey oldKey = false)

end Autoprize
