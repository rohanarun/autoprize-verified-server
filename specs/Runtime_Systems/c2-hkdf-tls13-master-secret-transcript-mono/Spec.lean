namespace Autoprize

def PTls13MasterSecret3TranscriptLen (msgs : List Nat) : Nat :=
  msgs.foldl (fun acc m => acc + m) 0

def Statement : Prop :=
  ∀ msgs : List Nat, ∀ m : Nat, 0 < m →
    PTls13MasterSecret3TranscriptLen msgs < PTls13MasterSecret3TranscriptLen (msgs ++ [m])

end Autoprize
