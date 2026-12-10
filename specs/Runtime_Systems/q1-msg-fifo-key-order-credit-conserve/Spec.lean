namespace Autoprize

structure PQ1MsgFifoKeyOrder4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgFifoKeyOrder4Dispatch (f : PQ1MsgFifoKeyOrder4Flow) : PQ1MsgFifoKeyOrder4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgFifoKeyOrder4Flow, (PQ1MsgFifoKeyOrder4Dispatch f).inflight + (PQ1MsgFifoKeyOrder4Dispatch f).credits = f.inflight + f.credits

end Autoprize
