namespace Autoprize

inductive StreamClass where
  | clientBidi | serverBidi | clientUni | serverUni
  deriving DecidableEq

def classTag : StreamClass -> Nat
  | .clientBidi => 0
  | .serverBidi => 1
  | .clientUni  => 2
  | .serverUni  => 3

def encodeStreamId (c : StreamClass) (seq : Nat) : Nat :=
  4 * seq + classTag c

def decodeStreamId (sid : Nat) : StreamClass × Nat :=
  let cls := match sid % 4 with
    | 0 => .clientBidi
    | 1 => .serverBidi
    | 2 => .clientUni
    | _ => .serverUni
  (cls, sid / 4)

def Statement : Prop :=
  (∀ c seq, decodeStreamId (encodeStreamId c seq) = (c, seq)) ∧
  (∀ sid, let p := decodeStreamId sid; encodeStreamId p.1 p.2 = sid) ∧
  (∀ c1 s1 c2 s2, encodeStreamId c1 s1 = encodeStreamId c2 s2 -> c1 = c2 ∧ s1 = s2)

end Autoprize
