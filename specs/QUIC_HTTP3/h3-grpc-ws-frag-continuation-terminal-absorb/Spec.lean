namespace Autoprize

def PWsFragContinuation1Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PWsFragContinuation1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PWsFragContinuation1Run n (PWsFragContinuation1Step s)

def Statement : Prop :=
  ∀ n : Nat, PWsFragContinuation1Run n 7 = 7

end Autoprize
