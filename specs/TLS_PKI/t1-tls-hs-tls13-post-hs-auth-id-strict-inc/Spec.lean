namespace Autoprize

def PTls13PostHsAuth5NextId (id : Nat) : Nat := id + 2

def PTls13PostHsAuth5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PTls13PostHsAuth5AllocN n (PTls13PostHsAuth5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PTls13PostHsAuth5AllocN n id = id + 2 * n ∧ PTls13PostHsAuth5AllocN n id % 2 = id % 2

end Autoprize
