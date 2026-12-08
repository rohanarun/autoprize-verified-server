namespace Autoprize

inductive FrameKind where
  | headers (endHeaders : Bool)
  | continuation (endHeaders : Bool)
  | data
  deriving DecidableEq

structure FrameState where
  inBlock   : Option Nat
  connError : Bool
  accepted  : List (Nat × FrameKind)
  deriving DecidableEq

inductive Step : FrameState -> FrameState -> Prop where
  | recvFrame (s : FrameState) (sid : Nat) (fk : FrameKind) :
      s.connError = false ->
      Step s (match s.inBlock, fk with
        | none, .headers true =>
            { s with accepted := (sid, fk) :: s.accepted }
        | none, .headers false =>
            { s with inBlock := some sid, accepted := (sid, fk) :: s.accepted }
        | none, .data =>
            { s with accepted := (sid, fk) :: s.accepted }
        | none, .continuation _ =>
            { s with connError := true }
        | some cur, .continuation true =>
            if cur = sid then { s with inBlock := none, accepted := (sid, fk) :: s.accepted }
            else { s with connError := true }
        | some cur, .continuation false =>
            if cur = sid then { s with accepted := (sid, fk) :: s.accepted }
            else { s with connError := true }
        | some _, _ =>
            { s with connError := true })

inductive Reachable : FrameState -> Prop where
  | base : Reachable { inBlock := none, connError := false, accepted := [] }
  | step {s s' : FrameState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s s' sid, Reachable s -> s.inBlock = some sid -> Step s s' -> s'.connError = false ->
    ∃ endH, s'.accepted = (sid, .continuation endH) :: s.accepted ∧
      ((endH = true ∧ s'.inBlock = none) ∨ (endH = false ∧ s'.inBlock = some sid))

end Autoprize
