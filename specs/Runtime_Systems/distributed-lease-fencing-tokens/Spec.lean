namespace Autoprize

structure WriteOp where
  token : Nat
  val   : Nat
  deriving DecidableEq

structure State where
  nextToken   : Nat
  maxSeen     : Nat
  storedVal   : Nat
  accepted    : List WriteOp

def initState : State :=
  { nextToken := 1, maxSeen := 0, storedVal := 0, accepted := [] }

inductive Step : State -> State -> Prop where
  | grantLease (s : State) :
      Step s { s with nextToken := s.nextToken + 1 }
  | acceptWrite (s : State) (tok val : Nat)
      (hIssued : tok < s.nextToken)
      (hFence : tok ≥ s.maxSeen) :
      Step s
        { s with
          maxSeen   := tok
          storedVal := val
          accepted  := { token := tok, val := val } :: s.accepted }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

inductive MultiStep : State -> State -> Prop where
  | refl (s : State) : MultiStep s s
  | step {a b c : State} : Step a b -> MultiStep b c -> MultiStep a c

/-- Accepted writes are ordered with monotonically non-increasing tokens (newest first). -/
def MonoAccepted : List WriteOp -> Prop
  | [] => True
  | w :: ws => (∀ w' ∈ ws, w'.token ≤ w.token) ∧ MonoAccepted ws

/-- Fencing-Token Safety:
    (1) Every accepted write history is monotonically non-decreasing in fencing token;
    (2) Once a write with token t2 is accepted, no future step can ever accept a stale write with t1 < t2. -/
def Statement : Prop :=
  (∀ s, Reachable s -> MonoAccepted s.accepted ∧ ∀ w ∈ s.accepted, w.token ≤ s.maxSeen) ∧
  (∀ s s' w2, Reachable s -> MultiStep s s' ->
    w2 ∈ s.accepted ->
    ∀ w1 ∈ s'.accepted, w1.token < w2.token -> w1 ∈ s.accepted)

end Autoprize
