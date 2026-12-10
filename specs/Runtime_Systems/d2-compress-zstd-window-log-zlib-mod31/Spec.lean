namespace Autoprize

def PD2CompressZstdWindowLog6HdrValid (cmf flg : Nat) : Bool := decide ((cmf * 256 + flg) % 31 = 0)

def Statement : Prop :=
  ∀ c f : Nat, PD2CompressZstdWindowLog6HdrValid c f = true → 31 ∣ (c * 256 + f)

end Autoprize
