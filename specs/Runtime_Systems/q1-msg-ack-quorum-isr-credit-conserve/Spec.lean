namespace Autoprize

structure PQ1MsgAckQuorumIsr4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgAckQuorumIsr4Dispatch (f : PQ1MsgAckQuorumIsr4Flow) : PQ1MsgAckQuorumIsr4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgAckQuorumIsr4Flow, (PQ1MsgAckQuorumIsr4Dispatch f).inflight + (PQ1MsgAckQuorumIsr4Dispatch f).credits = f.inflight + f.credits

end Autoprize
