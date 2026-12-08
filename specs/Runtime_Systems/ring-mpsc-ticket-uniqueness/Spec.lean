namespace Autoprize

def Statement : Prop :=
  ∀ (cap t1 t2 : Nat),
    cap > 0 →
    t1 < t2 →
    t2 - t1 < cap →
    t1 % cap ≠ t2 % cap

end Autoprize