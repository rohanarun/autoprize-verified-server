namespace Autoprize

structure EchOuterFrame where
  isOuter : Bool
  encLen : Nat
  payloadLen : Nat

def isValidOuterEchFrame (minPayloadLen : Nat) (f : EchOuterFrame) : Prop :=
  f.isOuter = true ∧ f.encLen = 32 ∧ minPayloadLen ≤ f.payloadLen

def buildGreaseEch (minPayloadLen extraPad : Nat) : EchOuterFrame :=
  { isOuter := true, encLen := 32, payloadLen := minPayloadLen + extraPad }

def Statement : Prop :=
  ∀ (minPayloadLen extraPad : Nat),
    isValidOuterEchFrame minPayloadLen (buildGreaseEch minPayloadLen extraPad) ∧
    (buildGreaseEch minPayloadLen extraPad).payloadLen ≥ minPayloadLen

end Autoprize