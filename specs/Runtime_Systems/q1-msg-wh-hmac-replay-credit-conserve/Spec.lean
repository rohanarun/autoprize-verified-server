namespace Autoprize

structure PQ1MsgWhHmacReplay4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgWhHmacReplay4Dispatch (f : PQ1MsgWhHmacReplay4Flow) : PQ1MsgWhHmacReplay4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgWhHmacReplay4Flow, (PQ1MsgWhHmacReplay4Dispatch f).inflight + (PQ1MsgWhHmacReplay4Dispatch f).credits = f.inflight + f.credits

end Autoprize
