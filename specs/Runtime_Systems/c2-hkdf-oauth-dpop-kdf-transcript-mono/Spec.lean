namespace Autoprize

def POauthDpopKdf3TranscriptLen (msgs : List Nat) : Nat :=
  msgs.foldl (fun acc m => acc + m) 0

def Statement : Prop :=
  ∀ msgs : List Nat, ∀ m : Nat, 0 < m →
    POauthDpopKdf3TranscriptLen msgs < POauthDpopKdf3TranscriptLen (msgs ++ [m])

end Autoprize
