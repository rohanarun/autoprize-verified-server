namespace Autoprize

structure PQ1MsgDelayQueueDue4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgDelayQueueDue4Dispatch (f : PQ1MsgDelayQueueDue4Flow) : PQ1MsgDelayQueueDue4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgDelayQueueDue4Flow, (PQ1MsgDelayQueueDue4Dispatch f).inflight + (PQ1MsgDelayQueueDue4Dispatch f).credits = f.inflight + f.credits

end Autoprize
