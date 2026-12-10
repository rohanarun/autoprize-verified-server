namespace Autoprize

structure PQ1MsgMqCreditFlow4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgMqCreditFlow4Dispatch (f : PQ1MsgMqCreditFlow4Flow) : PQ1MsgMqCreditFlow4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgMqCreditFlow4Flow, (PQ1MsgMqCreditFlow4Dispatch f).inflight + (PQ1MsgMqCreditFlow4Dispatch f).credits = f.inflight + f.credits

end Autoprize
