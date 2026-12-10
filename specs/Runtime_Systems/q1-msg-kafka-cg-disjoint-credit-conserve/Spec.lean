namespace Autoprize

structure PQ1MsgKafkaCgDisjoint4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgKafkaCgDisjoint4Dispatch (f : PQ1MsgKafkaCgDisjoint4Flow) : PQ1MsgKafkaCgDisjoint4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgKafkaCgDisjoint4Flow, (PQ1MsgKafkaCgDisjoint4Dispatch f).inflight + (PQ1MsgKafkaCgDisjoint4Dispatch f).credits = f.inflight + f.credits

end Autoprize
