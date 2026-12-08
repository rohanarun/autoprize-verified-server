namespace Autoprize

def stepGcra (T tau tat now : Nat) : Nat :=
  if tat ≤ now + tau then Nat.max now tat + T else tat

def repeatStep (T tau now : Nat) : Nat -> Nat -> Nat
  | 0, tat => tat
  | k + 1, tat => repeatStep T tau now k (stepGcra T tau tat now)

def Statement : Prop :=
  ∀ (T tau tat now c : Nat),
    tat ≤ now ->
    c * T ≤ tau + T ->
    c ≥ 1 ->
    repeatStep T tau now c tat = now + c * T

end Autoprize
