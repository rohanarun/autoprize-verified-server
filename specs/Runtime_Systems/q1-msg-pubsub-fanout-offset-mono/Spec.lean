namespace Autoprize

def PQ1MsgPubsubFanout0PublishN : Nat → Nat → Nat
  | 0, off => off
  | k + 1, off => PQ1MsgPubsubFanout0PublishN k (off + 1)

def Statement : Prop :=
  ∀ k off : Nat, PQ1MsgPubsubFanout0PublishN k off = off + k

end Autoprize
