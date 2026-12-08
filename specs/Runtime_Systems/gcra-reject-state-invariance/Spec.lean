namespace Autoprize

structure GcraRun where
  tat      : Nat
  admitted : Nat

def stepGcraCount (T tau : Nat) (s : GcraRun) (now : Nat) : GcraRun :=
  if s.tat ≤ now + tau then
    { tat := Nat.max now s.tat + T, admitted := s.admitted + 1 }
  else
    s

def runGcraCount (T tau tat0 : Nat) (ts : List Nat) : GcraRun :=
  ts.foldl (stepGcraCount T tau) { tat := tat0, admitted := 0 }

def Statement : Prop :=
  ∀ (T tau tat0 : Nat) (ts : List Nat),
    (∀ t, t ∈ ts -> t + tau < tat0) ->
    runGcraCount T tau tat0 ts = { tat := tat0, admitted := 0 }

end Autoprize
