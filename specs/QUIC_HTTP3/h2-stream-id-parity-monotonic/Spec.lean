namespace Autoprize

def clientStreamId (k : Nat) : Nat := 2 * k + 1
def serverStreamId (k : Nat) : Nat := 2 * (k + 1)

def Statement : Prop :=
  (∀ k : Nat, clientStreamId k ≠ 0 ∧ serverStreamId k ≠ 0) ∧
  (∀ a b : Nat, clientStreamId a ≠ serverStreamId b) ∧
  (∀ a b : Nat, a < b → clientStreamId a < clientStreamId b) ∧
  (∀ a b : Nat, a < b → serverStreamId a < serverStreamId b)

end Autoprize
