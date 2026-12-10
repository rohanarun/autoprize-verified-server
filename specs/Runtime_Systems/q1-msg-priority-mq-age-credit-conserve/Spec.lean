namespace Autoprize

structure PQ1MsgPriorityMqAge4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgPriorityMqAge4Dispatch (f : PQ1MsgPriorityMqAge4Flow) : PQ1MsgPriorityMqAge4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgPriorityMqAge4Flow, (PQ1MsgPriorityMqAge4Dispatch f).inflight + (PQ1MsgPriorityMqAge4Dispatch f).credits = f.inflight + f.credits

end Autoprize
