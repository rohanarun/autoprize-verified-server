namespace Autoprize

structure PQ1MsgKafkaOffsetMono4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgKafkaOffsetMono4Dispatch (f : PQ1MsgKafkaOffsetMono4Flow) : PQ1MsgKafkaOffsetMono4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgKafkaOffsetMono4Flow, (PQ1MsgKafkaOffsetMono4Dispatch f).inflight + (PQ1MsgKafkaOffsetMono4Dispatch f).credits = f.inflight + f.credits

end Autoprize
