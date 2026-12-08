namespace Autoprize

structure MaxStreamsState where
  maxStreams : Nat
  opened     : List Nat
  deriving DecidableEq

inductive Step : MaxStreamsState -> MaxStreamsState -> Prop where
  | recvMaxStreams (s : MaxStreamsState) (adv : Nat) :
      Step s { s with maxStreams := max s.maxStreams adv }
  | openClientBidi (s : MaxStreamsState) (sid : Nat) :
      sid % 4 = 0 ->
      sid / 4 < s.maxStreams ->
      sid ∉ s.opened ->
      Step s { s with opened := sid :: s.opened }

inductive Reachable (initMax : Nat) : MaxStreamsState -> Prop where
  | base : Reachable initMax { maxStreams := initMax, opened := [] }
  | step {s s' : MaxStreamsState} : Reachable initMax s -> Step s s' -> Reachable initMax s'

def Statement : Prop :=
  ∀ initMax s, Reachable initMax s ->
    initMax ≤ s.maxStreams ∧
    s.opened.Nodup ∧
    (∀ sid ∈ s.opened, sid % 4 = 0 ∧ sid / 4 < s.maxStreams)

end Autoprize
