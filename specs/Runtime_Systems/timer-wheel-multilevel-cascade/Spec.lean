namespace Autoprize

def Statement : Prop :=
  ∀ (w0 w1 d : Nat),
    w0 > 0 →
    w1 > 0 →
    d < w0 * w1 →
    d % w0 < w0 ∧
    d / w0 < w1 ∧
    (d / w0) * w0 + (d % w0) = d

end Autoprize