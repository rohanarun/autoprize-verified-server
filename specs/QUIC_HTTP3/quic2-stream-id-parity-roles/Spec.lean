namespace Autoprize

inductive StreamRole where
  | clientBidi
  | serverBidi
  | clientUni
  | serverUni
  deriving DecidableEq, Repr

def classifyStream (sid : Nat) : StreamRole :=
  match sid % 4 with
  | 0 => .clientBidi
  | 1 => .serverBidi
  | 2 => .clientUni
  | _ => .serverUni

def nextStreamId (sid : Nat) : Nat := sid + 4

def roleOffset : StreamRole → Nat
  | .clientBidi => 0
  | .serverBidi => 1
  | .clientUni => 2
  | .serverUni => 3

def Statement : Prop :=
  (∀ sid : Nat, classifyStream (nextStreamId sid) = classifyStream sid ∧ sid < nextStreamId sid) ∧
  (∀ r : StreamRole, ∀ k : Nat, classifyStream (4 * k + roleOffset r) = r) ∧
  (∀ s1 s2 : Nat, classifyStream s1 = classifyStream s2 → s1 % 4 = s2 % 4)

end Autoprize