namespace Autoprize

def Statement : Prop :=
  ∀ n w r : Nat, w ≤ n → r ≤ n → w + r > n → 0 < w + r - n

end Autoprize
