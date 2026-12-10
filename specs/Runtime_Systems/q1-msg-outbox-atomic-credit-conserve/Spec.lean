namespace Autoprize

structure PQ1MsgOutboxAtomic4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgOutboxAtomic4Dispatch (f : PQ1MsgOutboxAtomic4Flow) : PQ1MsgOutboxAtomic4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgOutboxAtomic4Flow, (PQ1MsgOutboxAtomic4Dispatch f).inflight + (PQ1MsgOutboxAtomic4Dispatch f).credits = f.inflight + f.credits

end Autoprize
