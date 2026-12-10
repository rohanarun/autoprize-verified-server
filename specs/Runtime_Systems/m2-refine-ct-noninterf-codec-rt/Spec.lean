namespace Autoprize

def PM2RefineCtNoninterf2Encode (a b : Nat) : Nat := a * 64 + b
def PM2RefineCtNoninterf2Decode (w : Nat) : Nat × Nat := (w / 64, w % 64)

def Statement : Prop :=
  ∀ a b : Nat, b < 64 → PM2RefineCtNoninterf2Decode (PM2RefineCtNoninterf2Encode a b) = (a, b)

end Autoprize
