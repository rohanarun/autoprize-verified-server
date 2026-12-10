namespace Autoprize

def PM2RefineFfiAbiLayout2Encode (a b : Nat) : Nat := a * 64 + b
def PM2RefineFfiAbiLayout2Decode (w : Nat) : Nat × Nat := (w / 64, w % 64)

def Statement : Prop :=
  ∀ a b : Nat, b < 64 → PM2RefineFfiAbiLayout2Decode (PM2RefineFfiAbiLayout2Encode a b) = (a, b)

end Autoprize
