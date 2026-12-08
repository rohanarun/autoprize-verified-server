namespace Autoprize

def encodeVarint14 (n : Nat) : List Nat :=
  if n < 64 then [n]
  else [64 + n / 256, n % 256]

def decodeVarint14 : List Nat -> Option Nat
  | [b0] => if b0 < 64 then some b0 else none
  | [b0, b1] =>
      if 64 ≤ b0 ∧ b0 < 128 ∧ b1 < 256 then some ((b0 - 64) * 256 + b1)
      else none
  | _ => none

def Statement : Prop :=
  ∀ n, n < 16384 -> decodeVarint14 (encodeVarint14 n) = some n

end Autoprize
