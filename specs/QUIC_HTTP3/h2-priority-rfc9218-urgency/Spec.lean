namespace Autoprize

structure ReadyStream where
  streamId : Nat
  urgency : Nat
  deriving DecidableEq, Repr

def betterStream (a b : ReadyStream) : ReadyStream :=
  if b.urgency < a.urgency then b else a

def pickNext (s : ReadyStream) (ss : List ReadyStream) : ReadyStream :=
  ss.foldl betterStream s

def Statement : Prop :=
  ∀ (s : ReadyStream) (ss : List ReadyStream),
    pickNext s ss ∈ s :: ss ∧
    ∀ x, x ∈ s :: ss → (pickNext s ss).urgency <= x.urgency

end Autoprize
