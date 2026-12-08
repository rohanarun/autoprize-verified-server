namespace Autoprize

def xorAcc : List UInt8 → List UInt8 → UInt8 → UInt8
  | [], [], acc => acc
  | x :: xs, y :: ys, acc => xorAcc xs ys (acc ||| (x ^^^ y))
  | _, _, _ => 1

def ctEq (a b : List UInt8) : Bool :=
  a.length == b.length && xorAcc a b 0 == 0

def Statement : Prop :=
  ∀ a b : List UInt8,
    ctEq a b = true ↔ a = b

end Autoprize