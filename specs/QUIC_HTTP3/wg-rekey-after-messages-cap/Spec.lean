namespace Autoprize

structure NonceRec where
  sessionId : Nat
  nonce : Nat
  deriving DecidableEq, Repr

structure WgNonceState where
  rejectLimit : Nat
  sessionId : Nat
  sendNonce : Nat
  sent : List NonceRec
  deriving DecidableEq, Repr

def noDupRec : List NonceRec → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDupRec xs

inductive WgNonceStep : WgNonceState → WgNonceState → Prop where
  | sendMsg (s : WgNonceState) (hCap : s.sendNonce < s.rejectLimit) :
      WgNonceStep s {
        s with
        sendNonce := s.sendNonce + 1
        sent := { sessionId := s.sessionId, nonce := s.sendNonce } :: s.sent
      }
  | rekey (s : WgNonceState) :
      WgNonceStep s { s with sessionId := s.sessionId + 1, sendNonce := 0 }

inductive WgNonceReach : WgNonceState → WgNonceState → Prop where
  | refl (s : WgNonceState) : WgNonceReach s s
  | step {s1 s2 s3 : WgNonceState} : WgNonceStep s1 s2 → WgNonceReach s2 s3 → WgNonceReach s1 s3

def Statement : Prop :=
  ∀ (lim : Nat) (s : WgNonceState),
    WgNonceReach { rejectLimit := lim, sessionId := 0, sendNonce := 0, sent := [] } s →
    s.sendNonce ≤ lim ∧
    noDupRec s.sent ∧
    (∀ r : NonceRec, r ∈ s.sent → r.nonce < lim ∧ (r.sessionId < s.sessionId ∨ (r.sessionId = s.sessionId ∧ r.nonce < s.sendNonce)))

end Autoprize