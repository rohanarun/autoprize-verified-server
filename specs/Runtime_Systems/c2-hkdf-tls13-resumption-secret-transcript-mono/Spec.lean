namespace Autoprize

def PTls13ResumptionSecret3TranscriptLen (msgs : List Nat) : Nat :=
  msgs.foldl (fun acc m => acc + m) 0

def Statement : Prop :=
  ∀ msgs : List Nat, ∀ m : Nat, 0 < m →
    PTls13ResumptionSecret3TranscriptLen msgs < PTls13ResumptionSecret3TranscriptLen (msgs ++ [m])

end Autoprize
