namespace Autoprize

def Statement : Prop :=
  ∀ (cap head tail i : Nat),
    cap > 0 →
    head ≤ i →
    i < tail →
    tail - head < cap →
    tail % cap ≠ i % cap

end Autoprize