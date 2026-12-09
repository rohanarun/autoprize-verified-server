namespace Autoprize

def PSecp384r1Mlkem10246Combine (ssClassic ssPQ : Nat) : Nat :=
  ssClassic * 3329 + ssPQ

def Statement : Prop :=
  ∀ c1 c2 p1 p2 : Nat, p1 < 3329 → p2 < 3329 →
    PSecp384r1Mlkem10246Combine c1 p1 = PSecp384r1Mlkem10246Combine c2 p2 → c1 = c2 ∧ p1 = p2

end Autoprize
