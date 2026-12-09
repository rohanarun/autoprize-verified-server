namespace Autoprize

def PJwtCekDerive3TranscriptLen (msgs : List Nat) : Nat :=
  msgs.foldl (fun acc m => acc + m) 0

def Statement : Prop :=
  ∀ msgs : List Nat, ∀ m : Nat, 0 < m →
    PJwtCekDerive3TranscriptLen msgs < PJwtCekDerive3TranscriptLen (msgs ++ [m])

end Autoprize
