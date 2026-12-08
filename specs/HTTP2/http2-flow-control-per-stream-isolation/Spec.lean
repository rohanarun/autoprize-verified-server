namespace Autoprize

structure MultiFlow where
  connWin   : Nat
  streamWin : Nat -> Nat
  sentBy    : Nat -> Nat
  totalSent : Nat

def upd (f : Nat -> Nat) (k v : Nat) : Nat -> Nat :=
  fun x => if x = k then v else f x

inductive Step : MultiFlow -> MultiFlow -> Prop where
  | sendData (s : MultiFlow) (sid n : Nat) :
      n ≤ s.connWin -> n ≤ s.streamWin sid ->
      Step s {
        connWin := s.connWin - n
        streamWin := upd s.streamWin sid (s.streamWin sid - n)
        sentBy := upd s.sentBy sid (s.sentBy sid + n)
        totalSent := s.totalSent + n }

inductive Reachable (initConn initStr : Nat) : MultiFlow -> Prop where
  | base : Reachable initConn initStr {
      connWin := initConn, streamWin := fun _ => initStr, sentBy := fun _ => 0, totalSent := 0 }
  | step {s s' : MultiFlow} : Reachable initConn initStr s -> Step s s' -> Reachable initConn initStr s'

def Statement : Prop :=
  ∀ initConn initStr s, Reachable initConn initStr s ->
    s.totalSent + s.connWin = initConn ∧
    (∀ sid, s.sentBy sid + s.streamWin sid = initStr) ∧
    (∀ s' sid other, Step s s' -> other ≠ sid ->
      s'.streamWin other = s.streamWin other ∨ s'.streamWin sid = s.streamWin sid)

end Autoprize
