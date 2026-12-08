namespace Autoprize

structure StreamFrame where
  offset : Nat
  len    : Nat
  fin    : Bool
  deriving DecidableEq

structure QuicStreamState where
  maxEnd    : Nat
  finalSize : Option Nat
  frames    : List StreamFrame
  deriving DecidableEq

inductive Step : QuicStreamState -> QuicStreamState -> Prop where
  | recvNonFin (s : QuicStreamState) (off len : Nat) :
      (∀ f, s.finalSize = some f -> off + len ≤ f) ->
      Step s {
        maxEnd := max s.maxEnd (off + len)
        finalSize := s.finalSize
        frames := { offset := off, len := len, fin := false } :: s.frames }
  | recvFin (s : QuicStreamState) (off len : Nat) :
      s.maxEnd ≤ off + len ->
      (∀ f, s.finalSize = some f -> off + len = f) ->
      Step s {
        maxEnd := off + len
        finalSize := some (off + len)
        frames := { offset := off, len := len, fin := true } :: s.frames }

inductive Reachable : QuicStreamState -> Prop where
  | base : Reachable { maxEnd := 0, finalSize := none, frames := [] }
  | step {s s' : QuicStreamState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ fr ∈ s.frames, fr.offset + fr.len ≤ s.maxEnd) ∧
    (∀ f, s.finalSize = some f -> s.maxEnd ≤ f ∧ ∀ fr ∈ s.frames, fr.offset + fr.len ≤ f)

end Autoprize
