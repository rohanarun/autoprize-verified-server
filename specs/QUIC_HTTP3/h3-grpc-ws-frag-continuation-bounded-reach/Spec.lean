namespace Autoprize

def PWsFragContinuation3Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PWsFragContinuation3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PWsFragContinuation3Run n (PWsFragContinuation3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 7 → PWsFragContinuation3Run n s = min (s + n) 7

end Autoprize
