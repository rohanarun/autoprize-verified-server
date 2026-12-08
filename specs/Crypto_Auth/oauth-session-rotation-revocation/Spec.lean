namespace Autoprize

structure Family where
  fid     : Nat
  userId  : Nat
  curGen  : Nat
  revoked : Bool
  deriving DecidableEq

structure Token where
  fid : Nat
  gen : Nat
  deriving DecidableEq

structure AuthEvent where
  fid    : Nat
  userId : Nat
  gen    : Nat
  deriving DecidableEq

structure State where
  families : Nat -> Option Family
  issued   : List Token
  accepted : List AuthEvent

def initState : State :=
  { families := fun _ => none, issued := [], accepted := [] }

inductive Step : State -> State -> Prop where
  | login (s : State) (fid userId : Nat)
      (hFresh : s.families fid = none) :
      Step s
        { families := fun i => if i = fid then some { fid := fid, userId := userId, curGen := 0, revoked := false } else s.families i
          issued   := { fid := fid, gen := 0 } :: s.issued
          accepted := s.accepted }
  | rotateValid (s : State) (f : Family)
      (hFam : s.families f.fid = some f)
      (hActive : f.revoked = false)
      (hIssued : { fid := f.fid, gen := f.curGen } ∈ s.issued) :
      Step s
        { families := fun i => if i = f.fid then some { f with curGen := f.curGen + 1 } else s.families i
          issued   := { fid := f.fid, gen := f.curGen + 1 } :: s.issued
          accepted := { fid := f.fid, userId := f.userId, gen := f.curGen + 1 } :: s.accepted }
  | replayDetected (s : State) (f : Family) (tok : Token)
      (hFam : s.families f.fid = some f)
      (hSame : tok.fid = f.fid)
      (hStale : tok.gen < f.curGen) :
      Step s
        { s with families := fun i => if i = f.fid then some { f with revoked := true } else s.families i }
  | logout (s : State) (f : Family)
      (hFam : s.families f.fid = some f) :
      Step s
        { s with families := fun i => if i = f.fid then some { f with revoked := true } else s.families i }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

inductive MultiStep : State -> State -> Prop where
  | refl (s : State) : MultiStep s s
  | step {a b c : State} : Step a b -> MultiStep b c -> MultiStep a c

/-- Session Rotation & Revocation Safety:
    (1) Once a family is revoked (by logout or replay detection), it remains permanently revoked and
        no future step ever accepts any new auth event for that family;
    (2) Every accepted auth event in any reachable state matches a real family's userId and gen <= curGen. -/
def Statement : Prop :=
  (∀ s s' fid f,
    Reachable s -> MultiStep s s' ->
    s.families fid = some f -> f.revoked = true ->
    ∃ f', s'.families fid = some f' ∧ f'.revoked = true ∧
      ∀ ev ∈ s'.accepted, ev.fid = fid -> ev ∈ s.accepted) ∧
  (∀ s, Reachable s ->
    ∀ ev ∈ s.accepted,
      ∃ f, s.families ev.fid = some f ∧ f.userId = ev.userId ∧ ev.gen ≤ f.curGen)

end Autoprize
