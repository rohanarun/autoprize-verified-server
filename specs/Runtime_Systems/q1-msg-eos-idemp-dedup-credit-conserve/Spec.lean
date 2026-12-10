namespace Autoprize

structure PQ1MsgEosIdempDedup4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgEosIdempDedup4Dispatch (f : PQ1MsgEosIdempDedup4Flow) : PQ1MsgEosIdempDedup4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgEosIdempDedup4Flow, (PQ1MsgEosIdempDedup4Dispatch f).inflight + (PQ1MsgEosIdempDedup4Dispatch f).credits = f.inflight + f.credits

end Autoprize
