namespace Autoprize

def pskExtType : Nat := 41

def pskIsLastValid : List Nat → Bool
  | [] => true
  | [x] => true
  | x :: y :: rest => (x != pskExtType) && pskIsLastValid (y :: rest)

def Statement : Prop :=
  ∀ (exts : List Nat) (i : Nat),
    pskIsLastValid exts = true →
    exts[i]? = some pskExtType →
    i + 1 = exts.length

end Autoprize