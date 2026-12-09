namespace Autoprize

def PProxyRetryIdemp5NextId (id : Nat) : Nat := id + 2

def PProxyRetryIdemp5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyRetryIdemp5AllocN n (PProxyRetryIdemp5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyRetryIdemp5AllocN n id = id + 2 * n ∧ PProxyRetryIdemp5AllocN n id % 2 = id % 2

end Autoprize
