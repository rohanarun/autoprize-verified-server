namespace Autoprize

structure CcState where
  cwnd          : Nat
  bytesInFlight : Nat
  unacked       : List Nat
  deriving DecidableEq

inductive Step (minCwnd : Nat) : CcState -> CcState -> Prop where
  | sendPkt (s : CcState) (sz : Nat) :
      s.bytesInFlight + sz ≤ s.cwnd ->
      Step minCwnd s {
        cwnd := s.cwnd
        bytesInFlight := s.bytesInFlight + sz
        unacked := sz :: s.unacked }
  | ackPkt (s : CcState) (sz : Nat) :
      sz ∈ s.unacked ->
      Step minCwnd s {
        cwnd := s.cwnd + sz
        bytesInFlight := s.bytesInFlight - sz
        unacked := s.unacked.erase sz }
  | losePkt (s : CcState) (sz : Nat) :
      sz ∈ s.unacked ->
      Step minCwnd s {
        cwnd := max minCwnd (s.cwnd / 2)
        bytesInFlight := s.bytesInFlight - sz
        unacked := s.unacked.erase sz }

inductive Reachable (minCwnd initCwnd : Nat) : CcState -> Prop where
  | base (h : minCwnd ≤ initCwnd) :
      Reachable minCwnd initCwnd { cwnd := initCwnd, bytesInFlight := 0, unacked := [] }
  | step {s s' : CcState} : Reachable minCwnd initCwnd s -> Step minCwnd s s' -> Reachable minCwnd initCwnd s'

def Statement : Prop :=
  ∀ minCwnd initCwnd s, Reachable minCwnd initCwnd s ->
    minCwnd ≤ s.cwnd ∧
    s.bytesInFlight = s.unacked.sum

end Autoprize
