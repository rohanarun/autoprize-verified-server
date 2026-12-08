namespace Autoprize

def maxWin : Nat := 2147483647

structure FlowState where
  streamWin : Nat
  connWin : Nat
  deriving DecidableEq, Repr

inductive FlowOp where
  | sendData (n : Nat)
  | updStream (inc : Nat)
  | updConn (inc : Nat)
  deriving DecidableEq, Repr

def stepFlow (st : FlowState) (op : FlowOp) : Option FlowState :=
  match op with
  | FlowOp.sendData n =>
    if n <= st.streamWin && n <= st.connWin then
      some { streamWin := st.streamWin - n, connWin := st.connWin - n }
    else none
  | FlowOp.updStream inc =>
    if 0 < inc && st.streamWin + inc <= maxWin then
      some { st with streamWin := st.streamWin + inc }
    else none
  | FlowOp.updConn inc =>
    if 0 < inc && st.connWin + inc <= maxWin then
      some { st with connWin := st.connWin + inc }
    else none

def runFlow : FlowState → List FlowOp → Option FlowState
  | st, [] => some st
  | st, op :: ops =>
    match stepFlow st op with
    | none => none
    | some st' => runFlow st' ops

def Statement : Prop :=
  ∀ (st st' : FlowState) (ops : List FlowOp),
    st.streamWin <= maxWin →
    st.connWin <= maxWin →
    runFlow st ops = some st' →
    st'.streamWin <= maxWin ∧ st'.connWin <= maxWin

end Autoprize
