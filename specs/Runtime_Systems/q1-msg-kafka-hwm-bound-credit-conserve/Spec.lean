namespace Autoprize

structure PQ1MsgKafkaHwmBound4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgKafkaHwmBound4Dispatch (f : PQ1MsgKafkaHwmBound4Flow) : PQ1MsgKafkaHwmBound4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgKafkaHwmBound4Flow, (PQ1MsgKafkaHwmBound4Dispatch f).inflight + (PQ1MsgKafkaHwmBound4Dispatch f).credits = f.inflight + f.credits

end Autoprize
