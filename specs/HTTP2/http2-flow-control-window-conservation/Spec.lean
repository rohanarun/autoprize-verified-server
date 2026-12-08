namespace Autoprize

def MAX_WIN : Nat := 2147483647

structure FlowState where
  connWin     : Nat
  streamWin   : Nat
  totalSent   : Nat
  connCredits : Nat
  strCredits  : Nat
  deriving DecidableEq

inductive Step (initWin : Nat) : FlowState -> FlowState -> Prop where
  | sendData (s : FlowState) (n : Nat) :
      n ≤ s.connWin -> n ≤ s.streamWin ->
      Step initWin s { s with
        connWin := s.connWin - n
        streamWin := s.streamWin - n
        totalSent := s.totalSent + n }
  | updateConn (s : FlowState) (inc : Nat) :
      0 < inc -> s.connWin + inc ≤ MAX_WIN ->
      Step initWin s { s with
        connWin := s.connWin + inc
        connCredits := s.connCredits + inc }
  | updateStream (s : FlowState) (inc : Nat) :
      0 < inc -> s.streamWin + inc ≤ MAX_WIN ->
      Step initWin s { s with
        streamWin := s.streamWin + inc
        strCredits := s.strCredits + inc }

inductive Reachable (initWin : Nat) : FlowState -> Prop where
  | base (h : initWin ≤ MAX_WIN) :
      Reachable initWin { connWin := initWin, streamWin := initWin, totalSent := 0, connCredits := 0, strCredits := 0 }
  | step {s s' : FlowState} : Reachable initWin s -> Step initWin s s' -> Reachable initWin s'

def Statement : Prop :=
  ∀ initWin s, Reachable initWin s ->
    s.connWin ≤ MAX_WIN ∧
    s.streamWin ≤ MAX_WIN ∧
    s.totalSent + s.connWin = initWin + s.connCredits ∧
    s.totalSent + s.streamWin = initWin + s.strCredits

end Autoprize
