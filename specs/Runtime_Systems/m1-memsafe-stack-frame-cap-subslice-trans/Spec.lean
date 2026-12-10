namespace Autoprize

def Statement : Prop :=
  ∀ o1 l1 o2 l2 total : Nat,
    o1 + l1 ≤ total → o2 + l2 ≤ l1 → (o1 + o2) + l2 ≤ total

end Autoprize
