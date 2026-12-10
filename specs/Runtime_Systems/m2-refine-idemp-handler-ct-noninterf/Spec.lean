namespace Autoprize

def PM2RefineIdempHandler5Trace (pubLen secretVal : Nat) : Nat := pubLen * 4 + (secretVal - secretVal)

def Statement : Prop :=
  ∀ p s1 s2 : Nat, PM2RefineIdempHandler5Trace p s1 = PM2RefineIdempHandler5Trace p s2

end Autoprize
