namespace Autoprize

def PSntrup7616Combine (ssClassic ssPQ : Nat) : Nat :=
  ssClassic * 4591 + ssPQ

def Statement : Prop :=
  ∀ c1 c2 p1 p2 : Nat, p1 < 4591 → p2 < 4591 →
    PSntrup7616Combine c1 p1 = PSntrup7616Combine c2 p2 → c1 = c2 ∧ p1 = p2

end Autoprize
