namespace Autoprize

structure PQ1MsgWhSsrfEgress4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgWhSsrfEgress4Dispatch (f : PQ1MsgWhSsrfEgress4Flow) : PQ1MsgWhSsrfEgress4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgWhSsrfEgress4Flow, (PQ1MsgWhSsrfEgress4Dispatch f).inflight + (PQ1MsgWhSsrfEgress4Dispatch f).credits = f.inflight + f.credits

end Autoprize
