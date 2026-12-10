namespace Autoprize

structure PQ1MsgBatchSizeCap4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgBatchSizeCap4Dispatch (f : PQ1MsgBatchSizeCap4Flow) : PQ1MsgBatchSizeCap4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgBatchSizeCap4Flow, (PQ1MsgBatchSizeCap4Dispatch f).inflight + (PQ1MsgBatchSizeCap4Dispatch f).credits = f.inflight + f.credits

end Autoprize
