namespace Autoprize

def PM2RefineVerifCompPass2Encode (a b : Nat) : Nat := a * 64 + b
def PM2RefineVerifCompPass2Decode (w : Nat) : Nat × Nat := (w / 64, w % 64)

def Statement : Prop :=
  ∀ a b : Nat, b < 64 → PM2RefineVerifCompPass2Decode (PM2RefineVerifCompPass2Encode a b) = (a, b)

end Autoprize
