namespace Autoprize

structure DataPkt where
  seq  : Nat
  byte : UInt8
  deriving DecidableEq

structure State where
  sent      : List UInt8
  inFlight  : List DataPkt
  recvBuf   : Nat -> Option UInt8
  delivered : List UInt8

def initState : State :=
  { sent := []
    inFlight := []
    recvBuf := fun _ => none
    delivered := [] }

inductive Step : State -> State -> Prop where
  | appSend (s : State) (b : UInt8) :
      Step s { s with sent := s.sent ++ [b] }
  | txPacket (s : State) (seq : Nat) (b : UInt8)
      (hInSent : s.sent[seq]? = some b) :
      Step s { s with inFlight := { seq := seq, byte := b } :: s.inFlight }
  | netDrop (s : State) (p : DataPkt) (pre post : List DataPkt)
      (hSplit : s.inFlight = pre ++ p :: post) :
      Step s { s with inFlight := pre ++ post }
  | netDup (s : State) (p : DataPkt)
      (hMem : p ∈ s.inFlight) :
      Step s { s with inFlight := p :: s.inFlight }
  | recvPacket (s : State) (p : DataPkt)
      (hMem : p ∈ s.inFlight) :
      Step s { s with recvBuf := fun i => if i = p.seq then some p.byte else s.recvBuf i }
  | deliverNext (s : State) (b : UInt8)
      (hNext : s.recvBuf s.delivered.length = some b) :
      Step s { s with delivered := s.delivered ++ [b] }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

/-- Reliable Ordered Stream Safety: delivered bytes are always an exact prefix of sent bytes. -/
def Statement : Prop :=
  ∀ (s : State), Reachable s ->
    s.delivered.length ≤ s.sent.length ∧
    s.delivered = s.sent.take s.delivered.length

end Autoprize
