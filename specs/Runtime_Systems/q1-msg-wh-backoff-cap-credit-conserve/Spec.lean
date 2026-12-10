namespace Autoprize

structure PQ1MsgWhBackoffCap4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgWhBackoffCap4Dispatch (f : PQ1MsgWhBackoffCap4Flow) : PQ1MsgWhBackoffCap4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgWhBackoffCap4Flow, (PQ1MsgWhBackoffCap4Dispatch f).inflight + (PQ1MsgWhBackoffCap4Dispatch f).credits = f.inflight + f.credits

end Autoprize
