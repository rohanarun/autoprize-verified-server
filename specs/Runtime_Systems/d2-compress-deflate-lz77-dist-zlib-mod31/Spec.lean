namespace Autoprize

def PD2CompressDeflateLz77Dist6HdrValid (cmf flg : Nat) : Bool := decide ((cmf * 256 + flg) % 31 = 0)

def Statement : Prop :=
  ∀ c f : Nat, PD2CompressDeflateLz77Dist6HdrValid c f = true → 31 ∣ (c * 256 + f)

end Autoprize
