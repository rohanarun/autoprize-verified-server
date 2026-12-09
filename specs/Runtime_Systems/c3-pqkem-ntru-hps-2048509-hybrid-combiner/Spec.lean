namespace Autoprize

def PNtruHps20485096Combine (ssClassic ssPQ : Nat) : Nat :=
  ssClassic * 2048 + ssPQ

def Statement : Prop :=
  ∀ c1 c2 p1 p2 : Nat, p1 < 2048 → p2 < 2048 →
    PNtruHps20485096Combine c1 p1 = PNtruHps20485096Combine c2 p2 → c1 = c2 ∧ p1 = p2

end Autoprize
