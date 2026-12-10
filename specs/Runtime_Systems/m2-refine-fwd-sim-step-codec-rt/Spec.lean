namespace Autoprize

def PM2RefineFwdSimStep2Encode (a b : Nat) : Nat := a * 64 + b
def PM2RefineFwdSimStep2Decode (w : Nat) : Nat × Nat := (w / 64, w % 64)

def Statement : Prop :=
  ∀ a b : Nat, b < 64 → PM2RefineFwdSimStep2Decode (PM2RefineFwdSimStep2Encode a b) = (a, b)

end Autoprize
