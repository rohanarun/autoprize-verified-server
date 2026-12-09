namespace Autoprize

def PNoiseIkpsk2Mix3TranscriptLen (msgs : List Nat) : Nat :=
  msgs.foldl (fun acc m => acc + m) 0

def Statement : Prop :=
  ∀ msgs : List Nat, ∀ m : Nat, 0 < m →
    PNoiseIkpsk2Mix3TranscriptLen msgs < PNoiseIkpsk2Mix3TranscriptLen (msgs ++ [m])

end Autoprize
