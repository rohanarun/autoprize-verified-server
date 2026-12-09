namespace Autoprize

def PHpkeKeySchedule3TranscriptLen (msgs : List Nat) : Nat :=
  msgs.foldl (fun acc m => acc + m) 0

def Statement : Prop :=
  ∀ msgs : List Nat, ∀ m : Nat, 0 < m →
    PHpkeKeySchedule3TranscriptLen msgs < PHpkeKeySchedule3TranscriptLen (msgs ++ [m])

end Autoprize
