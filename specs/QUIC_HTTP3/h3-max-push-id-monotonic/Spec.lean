namespace Autoprize

structure PushState where
  maxPushId : Nat
  cancelled : List Nat
  deriving DecidableEq, Repr

inductive PushFrame where
  | maxPush (m : Nat)
  | cancelPush (pid : Nat)
  deriving DecidableEq, Repr

def stepPush (st : PushState) (f : PushFrame) : Option PushState :=
  match f with
  | PushFrame.maxPush m =>
    if st.maxPushId <= m then some { st with maxPushId := m } else none
  | PushFrame.cancelPush pid =>
    some { st with cancelled := pid :: st.cancelled }

def runPush : PushState → List PushFrame → Option PushState
  | st, [] => some st
  | st, f :: fs =>
    match stepPush st f with
    | none => none
    | some st' => runPush st' fs

def pushAllowed (st : PushState) (pid : Nat) : Bool :=
  decide (pid <= st.maxPushId) && !(st.cancelled.contains pid)

def Statement : Prop :=
  (∀ (st st' : PushState) (fs : List PushFrame),
    runPush st fs = some st' →
    st.maxPushId <= st'.maxPushId ∧
    (∀ pid, pid ∈ st.cancelled → pid ∈ st'.cancelled)) ∧
  (∀ (st : PushState) (pid : Nat),
    pid ∈ st.cancelled → pushAllowed st pid = false)

end Autoprize
