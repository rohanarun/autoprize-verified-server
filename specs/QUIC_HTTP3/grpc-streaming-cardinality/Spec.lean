namespace Autoprize

inductive RpcMode where
  | unary
  | clientStream
  | serverStream
  | bidiStream
  deriving DecidableEq, Repr

def validCounts (m : RpcMode) (reqs resps : Nat) : Bool :=
  match m with
  | RpcMode.unary => decide (reqs <= 1) && decide (resps <= 1)
  | RpcMode.serverStream => decide (reqs <= 1)
  | RpcMode.clientStream => decide (resps <= 1)
  | RpcMode.bidiStream => true

def Statement : Prop :=
  (∀ reqs resps : Nat, validCounts RpcMode.unary reqs resps = true → reqs <= 1 ∧ resps <= 1) ∧
  (∀ reqs resps : Nat, validCounts RpcMode.serverStream reqs resps = true → reqs <= 1) ∧
  (∀ reqs resps : Nat, validCounts RpcMode.clientStream reqs resps = true → resps <= 1) ∧
  (∀ reqs resps : Nat, validCounts RpcMode.bidiStream reqs resps = true)

end Autoprize
