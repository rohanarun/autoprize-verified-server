namespace Autoprize

inductive H3StreamKind where
  | control | request
  deriving DecidableEq

inductive H3Frame where
  | settings | goaway | headers | data
  deriving DecidableEq

def frameAllowed (sk : H3StreamKind) (fr : H3Frame) : Bool :=
  match sk, fr with
  | .control, .settings => true
  | .control, .goaway   => true
  | .request, .headers  => true
  | .request, .data     => true
  | _, _                => false

structure H3State where
  controlStream : Option Nat
  connError     : Bool
  accepted      : List (H3StreamKind × H3Frame)
  deriving DecidableEq

inductive Step : H3State -> H3State -> Prop where
  | openControl (s : H3State) (sid : Nat) :
      s.connError = false ->
      Step s (match s.controlStream with
        | none => { s with controlStream := some sid }
        | some _ => { s with connError := true })
  | recvFrame (s : H3State) (sk : H3StreamKind) (fr : H3Frame) :
      s.connError = false ->
      Step s (if frameAllowed sk fr then { s with accepted := (sk, fr) :: s.accepted }
              else { s with connError := true })

inductive Reachable : H3State -> Prop where
  | base : Reachable { controlStream := none, connError := false, accepted := [] }
  | step {s s' : H3State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ p ∈ s.accepted, frameAllowed p.1 p.2 = true) ∧
    (∀ p ∈ s.accepted, p.2 = .settings -> p.1 = .control) ∧
    (∀ p ∈ s.accepted, p.2 = .data -> p.1 = .request)

end Autoprize
