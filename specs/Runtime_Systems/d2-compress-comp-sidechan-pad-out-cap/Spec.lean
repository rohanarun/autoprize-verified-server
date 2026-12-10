namespace Autoprize

def PD2CompressCompSidechanPad1Emit (out chunk maxOut : Nat) : Nat :=
  if out + chunk ≤ maxOut then out + chunk else out

def PD2CompressCompSidechanPad1Stream (out maxOut : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl (fun a c => PD2CompressCompSidechanPad1Emit a c maxOut) out

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ out maxOut : Nat, out ≤ maxOut → PD2CompressCompSidechanPad1Stream out maxOut chunks ≤ maxOut

end Autoprize
