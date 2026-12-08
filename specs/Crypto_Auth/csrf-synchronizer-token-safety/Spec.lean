namespace Autoprize

structure Session where
  sid   : Nat
  uid   : Nat
  token : Nat
  deriving DecidableEq

structure PostReq where
  sid     : Nat
  token   : Nat
  action  : Nat
  byOwner : Bool   -- true iff initiated by the honest session owner
  deriving DecidableEq

structure State where
  sessions : Nat -> Option Session
  leaked   : Nat -> Bool           -- true iff token of sid was leaked (compromised user)
  executed : List (Nat × Nat × Bool)  -- (uid, action, byOwner)

def initState : State :=
  { sessions := fun _ => none, leaked := fun _ => false, executed := [] }

inductive Step : State -> State -> Prop where
  | createSession (s : State) (sid uid tok : Nat)
      (hFresh : s.sessions sid = none) :
      Step s { s with sessions := fun i => if i = sid then some { sid := sid, uid := uid, token := tok } else s.sessions i }
  | compromiseSession (s : State) (sid : Nat) :
      Step s { s with leaked := fun i => if i = sid then true else s.leaked i }
  | submitOwnerPost (s : State) (sess : Session) (action : Nat)
      (hSess : s.sessions sess.sid = some sess) :
      Step s { s with executed := (sess.uid, action, true) :: s.executed }
  | submitAttackerPost (s : State) (sess : Session) (guessedTok action : Nat)
      (hSess : s.sessions sess.sid = some sess)
      -- Attacker only knows sess.token if the session was compromised
      (hKnows : guessedTok = sess.token -> s.leaked sess.sid = true)
      (hCheck : guessedTok = sess.token) :
      Step s { s with executed := (sess.uid, action, false) :: s.executed }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

/-- CSRF Immunity: if no session is compromised, every executed state-mutating POST was initiated by the honest owner. -/
def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ sid, s.leaked sid = false) ->
    ∀ uid act byOwner, (uid, act, byOwner) ∈ s.executed -> byOwner = true

end Autoprize
