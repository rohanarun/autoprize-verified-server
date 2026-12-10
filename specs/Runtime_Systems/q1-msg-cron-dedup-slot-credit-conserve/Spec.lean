namespace Autoprize

structure PQ1MsgCronDedupSlot4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgCronDedupSlot4Dispatch (f : PQ1MsgCronDedupSlot4Flow) : PQ1MsgCronDedupSlot4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgCronDedupSlot4Flow, (PQ1MsgCronDedupSlot4Dispatch f).inflight + (PQ1MsgCronDedupSlot4Dispatch f).credits = f.inflight + f.credits

end Autoprize
