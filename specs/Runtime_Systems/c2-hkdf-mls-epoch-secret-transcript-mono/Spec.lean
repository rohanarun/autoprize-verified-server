namespace Autoprize

def PMlsEpochSecret3TranscriptLen (msgs : List Nat) : Nat :=
  msgs.foldl (fun acc m => acc + m) 0

def Statement : Prop :=
  ∀ msgs : List Nat, ∀ m : Nat, 0 < m →
    PMlsEpochSecret3TranscriptLen msgs < PMlsEpochSecret3TranscriptLen (msgs ++ [m])

end Autoprize
