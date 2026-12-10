namespace Autoprize

def PD2CompressCompSidechanPad4ClampWin (w : Nat) : Nat := min w 64

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressCompSidechanPad4ClampWin w) ≤ 2 ^ 64

end Autoprize
