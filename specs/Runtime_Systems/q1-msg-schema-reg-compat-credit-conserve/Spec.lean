namespace Autoprize

structure PQ1MsgSchemaRegCompat4Flow where
  inflight : Nat
  credits : Nat

def PQ1MsgSchemaRegCompat4Dispatch (f : PQ1MsgSchemaRegCompat4Flow) : PQ1MsgSchemaRegCompat4Flow :=
  if 0 < f.credits then { inflight := f.inflight + 1, credits := f.credits - 1 } else f

def Statement : Prop :=
  ∀ f : PQ1MsgSchemaRegCompat4Flow, (PQ1MsgSchemaRegCompat4Dispatch f).inflight + (PQ1MsgSchemaRegCompat4Dispatch f).credits = f.inflight + f.credits

end Autoprize
