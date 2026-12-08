namespace Autoprize

def joinWith (delim : Nat) : List (List Nat) -> List Nat
  | [] => []
  | [p] => p
  | p :: ps => p ++ delim :: joinWith delim ps

def splitOnAcc (delim : Nat) (cur : List Nat) : List Nat -> List (List Nat)
  | [] => [cur.reverse]
  | x :: xs =>
      if x = delim then cur.reverse :: splitOnAcc delim [] xs
      else splitOnAcc delim (x :: cur) xs

def splitOn (delim : Nat) (bs : List Nat) : List (List Nat) :=
  splitOnAcc delim [] bs

def Statement : Prop :=
  ∀ (delim : Nat) (parts : List (List Nat)),
    parts ≠ [] ->
    (∀ p ∈ parts, delim ∉ p) ->
    splitOn delim (joinWith delim parts) = parts

end Autoprize
