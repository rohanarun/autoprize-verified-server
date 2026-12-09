namespace Autoprize

def PTls13EmptyAppRec2Padded (n : Nat) : Nat := ((n + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13EmptyAppRec2Padded n ∧ PTls13EmptyAppRec2Padded n < n + 1

end Autoprize
