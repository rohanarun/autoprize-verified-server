namespace Autoprize

def stepGcra (T tau tat now : Nat) : Nat × Bool :=
  if tat ≤ now + tau then
    (Nat.max now tat + T, true)
  else
    (tat, false)

def Statement : Prop :=
  ∀ (T tau tat now : Nat),
    (stepGcra T tau tat now).2 = true ->
    let tat' := (stepGcra T tau tat now).1
    now + T ≤ tat' ∧ tat' ≤ now + tau + T

end Autoprize
