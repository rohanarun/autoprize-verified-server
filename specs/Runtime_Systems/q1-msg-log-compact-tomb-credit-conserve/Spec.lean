namespace Autoprize

structure PQ1MsgLogCompactTomb4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgLogCompactTomb4Dispatch (f : PQ1MsgLogCompactTomb4Flow) : PQ1MsgLogCompactTomb4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgLogCompactTomb4Flow, (PQ1MsgLogCompactTomb4Dispatch f).inflight + (PQ1MsgLogCompactTomb4Dispatch f).credits = f.inflight + f.credits

end Autoprize
