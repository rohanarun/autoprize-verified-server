namespace Autoprize

def stepGcra (T tau tat now : Nat) : Nat × Bool :=
  if tat ≤ now + tau then
    (Nat.max now tat + T, true)
  else
    (tat, false)

def Statement : Prop :=
  ∀ (T tau tat now : Nat),
    tat ≤ now ->
    stepGcra T tau tat now = (now + T, true) ∧
    now ≤ (stepGcra T tau tat now).1

end Autoprize
