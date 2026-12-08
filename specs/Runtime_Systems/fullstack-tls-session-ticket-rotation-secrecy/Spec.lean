namespace Autoprize

structure SessionTicket where
  keyId     : Nat
  sessionId : Nat
  expiresAt : Nat

def canResume (activeKeys revokedIds : List Nat) (now : Nat) (t : SessionTicket) : Bool :=
  activeKeys.contains t.keyId &&
  !(revokedIds.contains t.sessionId) &&
  decide (now < t.expiresAt)

def Statement : Prop :=
  ∀ (activeKeys revokedIds : List Nat) (now : Nat) (t : SessionTicket),
    canResume activeKeys revokedIds now t = true ->
    t.keyId ∈ activeKeys ∧ t.sessionId ∉ revokedIds ∧ now < t.expiresAt

end Autoprize
