namespace Autoprize

def PTls13MiddleboxCcs1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PTls13MiddleboxCcs1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13MiddleboxCcs1Run n (PTls13MiddleboxCcs1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13MiddleboxCcs1Run n 6 = 6

end Autoprize
