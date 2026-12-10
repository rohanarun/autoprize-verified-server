namespace Autoprize

def PM2RefineRefCompose5Trace (pubLen secretVal : Nat) : Nat := pubLen * 4 + (secretVal - secretVal)

def Statement : Prop :=
  ∀ p s1 s2 : Nat, PM2RefineRefCompose5Trace p s1 = PM2RefineRefCompose5Trace p s2

end Autoprize
