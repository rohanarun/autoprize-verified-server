namespace Autoprize

def stepGcra (T tau tat now : Nat) : Nat × Bool :=
  if tat ≤ now + tau then
    (Nat.max now tat + T, true)
  else
    (tat, false)

def runGcra (T tau : Nat) : Nat -> List Nat -> Nat
  | tat, [] => tat
  | tat, t :: ts => runGcra T tau (stepGcra T tau tat t).1 ts

def Statement : Prop :=
  ∀ (T tau tat0 : Nat) (ts : List Nat),
    tat0 ≤ runGcra T tau tat0 ts

end Autoprize
