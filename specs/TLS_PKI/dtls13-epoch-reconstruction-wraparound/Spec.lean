namespace Autoprize

def Statement : Prop :=
  ∀ cur a b : Nat,
    a ≤ cur →
    b ≤ cur →
    cur ≤ a + 3 →
    cur ≤ b + 3 →
    a % 4 = b % 4 →
    a = b

end Autoprize