namespace Autoprize

def PM2RefineCodecRoundtrip2Encode (a b : Nat) : Nat := a * 256 + b
def PM2RefineCodecRoundtrip2Decode (w : Nat) : Nat × Nat := (w / 256, w % 256)

def Statement : Prop :=
  ∀ a b : Nat, b < 256 → PM2RefineCodecRoundtrip2Decode (PM2RefineCodecRoundtrip2Encode a b) = (a, b)

end Autoprize
