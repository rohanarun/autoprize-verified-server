namespace Autoprize

def PProxyRetryIdemp1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyRetryIdemp1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyRetryIdemp1Run n (PProxyRetryIdemp1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyRetryIdemp1Run n 6 = 6

end Autoprize
