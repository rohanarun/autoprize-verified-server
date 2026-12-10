namespace Autoprize

def PM2RefineFfiSliceLen2Encode (a b : Nat) : Nat := a * 4096 + b
def PM2RefineFfiSliceLen2Decode (w : Nat) : Nat × Nat := (w / 4096, w % 4096)

def Statement : Prop :=
  ∀ a b : Nat, b < 4096 → PM2RefineFfiSliceLen2Decode (PM2RefineFfiSliceLen2Encode a b) = (a, b)

end Autoprize
