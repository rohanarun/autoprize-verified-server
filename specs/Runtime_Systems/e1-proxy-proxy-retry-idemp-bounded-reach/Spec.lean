namespace Autoprize

def PProxyRetryIdemp3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyRetryIdemp3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyRetryIdemp3Run n (PProxyRetryIdemp3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PProxyRetryIdemp3Run n s = min (s + n) 6

end Autoprize
