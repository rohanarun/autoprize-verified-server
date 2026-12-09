namespace Autoprize

def PTls13ResumptionSecret0LabelTag (domain labelId length : Nat) : Nat :=
  (domain * 64 + labelId) * 256 + length

def Statement : Prop :=
  ∀ d1 d2 l1 l2 n1 n2 : Nat,
    l1 < 64 → l2 < 64 → n1 < 256 → n2 < 256 →
    PTls13ResumptionSecret0LabelTag d1 l1 n1 = PTls13ResumptionSecret0LabelTag d2 l2 n2 →
    d1 = d2 ∧ l1 = l2 ∧ n1 = n2

end Autoprize
