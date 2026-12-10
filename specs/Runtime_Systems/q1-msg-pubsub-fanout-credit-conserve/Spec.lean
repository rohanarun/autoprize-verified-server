namespace Autoprize

structure PQ1MsgPubsubFanout4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgPubsubFanout4Dispatch (f : PQ1MsgPubsubFanout4Flow) : PQ1MsgPubsubFanout4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgPubsubFanout4Flow, (PQ1MsgPubsubFanout4Dispatch f).inflight + (PQ1MsgPubsubFanout4Dispatch f).credits = f.inflight + f.credits

end Autoprize
