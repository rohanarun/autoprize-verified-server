namespace Autoprize

def qMldsa : Nat := 8380417

def modPowFast (base exp m : Nat) : Nat :=
  match exp with
  | 0 => 1 % m
  | n + 1 => (base * modPowFast base n m) % m

def Statement : Prop :=
  qMldsa = 2 ^ 23 - 2 ^ 13 + 1 ∧
  (qMldsa - 1) % 512 = 0 ∧
  modPowFast 1753 256 qMldsa = qMldsa - 1 ∧
  modPowFast 1753 512 qMldsa = 1

end Autoprize