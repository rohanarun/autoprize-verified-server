namespace Autoprize

structure PQ1MsgDlqRetryCap4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgDlqRetryCap4Dispatch (f : PQ1MsgDlqRetryCap4Flow) : PQ1MsgDlqRetryCap4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgDlqRetryCap4Flow, (PQ1MsgDlqRetryCap4Dispatch f).inflight + (PQ1MsgDlqRetryCap4Dispatch f).credits = f.inflight + f.credits

end Autoprize
