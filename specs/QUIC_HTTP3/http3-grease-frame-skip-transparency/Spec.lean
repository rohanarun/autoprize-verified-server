namespace Autoprize

def isGreaseType (t : Nat) : Bool :=
  decide (33 ≤ t ∧ (t - 33) % 31 = 0)

def stripGrease (fs : List (Nat × Nat)) : List (Nat × Nat) :=
  fs.filter (fun f => !isGreaseType f.1)

def Statement : Prop :=
  (∀ fs f, f ∈ stripGrease fs -> isGreaseType f.1 = false) ∧
  (∀ fs, stripGrease (stripGrease fs) = stripGrease fs) ∧
  (∀ fs f, f ∈ fs -> (f.1 = 0 ∨ f.1 = 1 ∨ f.1 = 4 ∨ f.1 = 7) -> f ∈ stripGrease fs)

end Autoprize
