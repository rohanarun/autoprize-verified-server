namespace Autoprize

def PTls13KtlsTxOffload3Padded (n : Nat) : Nat := ((n + 64 - 1) / 64) * 64

def Statement : Prop :=
  ∀ n : Nat, PTls13KtlsTxOffload3Padded n % 64 = 0

end Autoprize
