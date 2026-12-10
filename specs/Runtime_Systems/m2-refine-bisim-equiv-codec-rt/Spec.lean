namespace Autoprize

def PM2RefineBisimEquiv2Encode (a b : Nat) : Nat := a * 64 + b
def PM2RefineBisimEquiv2Decode (w : Nat) : Nat × Nat := (w / 64, w % 64)

def Statement : Prop :=
  ∀ a b : Nat, b < 64 → PM2RefineBisimEquiv2Decode (PM2RefineBisimEquiv2Encode a b) = (a, b)

end Autoprize
