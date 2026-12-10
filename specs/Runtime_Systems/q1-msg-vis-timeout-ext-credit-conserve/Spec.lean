namespace Autoprize

structure PQ1MsgVisTimeoutExt4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgVisTimeoutExt4Dispatch (f : PQ1MsgVisTimeoutExt4Flow) : PQ1MsgVisTimeoutExt4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgVisTimeoutExt4Flow, (PQ1MsgVisTimeoutExt4Dispatch f).inflight + (PQ1MsgVisTimeoutExt4Dispatch f).credits = f.inflight + f.credits

end Autoprize
