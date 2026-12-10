namespace Autoprize

def PM2RefineFfiSliceLen5Trace (pubLen secretVal : Nat) : Nat := pubLen * 4 + (secretVal - secretVal)

def Statement : Prop :=
  ∀ p s1 s2 : Nat, PM2RefineFfiSliceLen5Trace p s1 = PM2RefineFfiSliceLen5Trace p s2

end Autoprize
