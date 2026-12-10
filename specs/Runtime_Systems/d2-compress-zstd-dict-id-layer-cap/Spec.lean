namespace Autoprize

def PD2CompressZstdDictId5LayerOk (layers : Nat) : Bool := decide (layers ≤ 3)

def Statement : Prop :=
  ∀ l : Nat, 3 < l → PD2CompressZstdDictId5LayerOk l = false

end Autoprize
