namespace Autoprize

def PCacheStampedeSf0Visible (xmin xmax snap : Nat) : Bool :=
  decide (xmin ≤ snap ∧ snap < xmax)

def Statement : Prop :=
  ∀ xmin xmax s1 s2 : Nat, s1 ≤ s2 → s2 < xmax →
    PCacheStampedeSf0Visible xmin xmax s1 = true → PCacheStampedeSf0Visible xmin xmax s2 = true

end Autoprize
