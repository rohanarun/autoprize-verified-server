namespace Autoprize

def PTls13HrrCookie1Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PTls13HrrCookie1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13HrrCookie1Run n (PTls13HrrCookie1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13HrrCookie1Run n 8 = 8

end Autoprize
