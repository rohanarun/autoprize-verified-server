namespace Autoprize

def PProxyDrain5035NextId (id : Nat) : Nat := id + 2

def PProxyDrain5035AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyDrain5035AllocN n (PProxyDrain5035NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyDrain5035AllocN n id = id + 2 * n ∧ PProxyDrain5035AllocN n id % 2 = id % 2

end Autoprize
