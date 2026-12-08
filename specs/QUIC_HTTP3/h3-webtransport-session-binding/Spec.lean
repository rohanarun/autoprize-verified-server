namespace Autoprize

structure WTStream where
  streamId : Nat
  sessionId : Nat
  deriving DecidableEq, Repr

def closeSession (sid : Nat) (streams : List WTStream) : List WTStream :=
  streams.filter (fun st => st.sessionId != sid)

def streamsOf (sid : Nat) (streams : List WTStream) : List WTStream :=
  streams.filter (fun st => st.sessionId == sid)

def Statement : Prop :=
  (∀ (sid : Nat) (streams : List WTStream),
    streamsOf sid (closeSession sid streams) = []) ∧
  (∀ (s1 s2 : Nat) (streams : List WTStream),
    s1 ≠ s2 → streamsOf s2 (closeSession s1 streams) = streamsOf s2 streams)

end Autoprize
