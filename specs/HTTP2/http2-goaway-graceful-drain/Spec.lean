namespace Autoprize

structure GoawayState where
  goawaySent  : Bool
  lastStream  : Nat
  maxOpened   : Nat
  openedIds   : List Nat
  deriving DecidableEq

inductive Step : GoawayState -> GoawayState -> Prop where
  | openStream (s : GoawayState) (sid : Nat) :
      sid > s.maxOpened ->
      (s.goawaySent = true -> sid ≤ s.lastStream) ->
      Step s { s with maxOpened := sid, openedIds := sid :: s.openedIds }
  | sendGoaway (s : GoawayState) (bound : Nat) :
      (s.goawaySent = false -> bound ≥ s.maxOpened) ->
      (s.goawaySent = true -> bound ≤ s.lastStream ∧ bound ≥ s.maxOpened) ->
      Step s { s with goawaySent := true, lastStream := bound }

inductive Reachable : GoawayState -> Prop where
  | base : Reachable { goawaySent := false, lastStream := 0, maxOpened := 0, openedIds := [] }
  | step {s s' : GoawayState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ sid ∈ s.openedIds, sid ≤ s.maxOpened) ∧
    (s.goawaySent = true -> ∀ sid ∈ s.openedIds, sid ≤ s.lastStream)

end Autoprize
