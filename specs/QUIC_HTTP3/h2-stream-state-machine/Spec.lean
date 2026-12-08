namespace Autoprize

inductive H2StreamState where
  | idle
  | openSt
  | halfClosedLocal
  | halfClosedRemote
  | closed
  deriving DecidableEq, Repr

inductive H2StreamStep : H2StreamState → H2StreamState → Prop where
  | sendHeaders : H2StreamStep H2StreamState.idle H2StreamState.openSt
  | sendES : H2StreamStep H2StreamState.openSt H2StreamState.halfClosedLocal
  | recvES : H2StreamStep H2StreamState.openSt H2StreamState.halfClosedRemote
  | rstOpen : H2StreamStep H2StreamState.openSt H2StreamState.closed
  | closeFromLocal : H2StreamStep H2StreamState.halfClosedLocal H2StreamState.closed
  | closeFromRemote : H2StreamStep H2StreamState.halfClosedRemote H2StreamState.closed

inductive H2StreamReach : H2StreamState → H2StreamState → Prop where
  | refl (s : H2StreamState) : H2StreamReach s s
  | step {a b c : H2StreamState} : H2StreamStep a b → H2StreamReach b c → H2StreamReach a c

def Statement : Prop :=
  (∀ s, H2StreamReach H2StreamState.closed s → s = H2StreamState.closed) ∧
  (¬ H2StreamReach H2StreamState.halfClosedLocal H2StreamState.openSt) ∧
  (¬ H2StreamReach H2StreamState.halfClosedRemote H2StreamState.openSt)

end Autoprize
