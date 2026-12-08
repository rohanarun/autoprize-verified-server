namespace Autoprize

def modPow (base exp m : Nat) : Nat :=
  match exp with
  | 0 => 1 % m
  | n + 1 => (base * modPow base n m) % m

def Statement : Prop :=
  (3329 - 1) % 256 = 0 ∧
  modPow 17 128 3329 = 3328 ∧
  modPow 17 256 3329 = 1

end Autoprize