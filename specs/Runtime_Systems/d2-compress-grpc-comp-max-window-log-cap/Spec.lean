namespace Autoprize

def PD2CompressGrpcCompMax4ClampWin (w : Nat) : Nat := min w 4194304

def Statement : Prop :=
  ∀ w : Nat, 2 ^ (PD2CompressGrpcCompMax4ClampWin w) ≤ 2 ^ 4194304

end Autoprize
