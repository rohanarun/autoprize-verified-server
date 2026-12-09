namespace Autoprize

def PTls13PostHsAuth1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PTls13PostHsAuth1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13PostHsAuth1Run n (PTls13PostHsAuth1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13PostHsAuth1Run n 6 = 6

end Autoprize
