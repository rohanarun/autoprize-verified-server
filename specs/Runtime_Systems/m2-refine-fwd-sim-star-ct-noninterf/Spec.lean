namespace Autoprize

def PM2RefineFwdSimStar5Trace (pubLen secretVal : Nat) : Nat := pubLen * 4 + (secretVal - secretVal)

def Statement : Prop :=
  ∀ p s1 s2 : Nat, PM2RefineFwdSimStar5Trace p s1 = PM2RefineFwdSimStar5Trace p s2

end Autoprize
