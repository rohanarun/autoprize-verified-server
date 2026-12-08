namespace Autoprize

structure Bucket where
  le    : Nat
  count : Nat

def boundsSorted : List Bucket -> Prop
  | [] => True
  | [_] => True
  | b1 :: b2 :: rest => b1.le ≤ b2.le ∧ boundsSorted (b2 :: rest)

def countsSorted : List Bucket -> Prop
  | [] => True
  | [_] => True
  | b1 :: b2 :: rest => b1.count ≤ b2.count ∧ countsSorted (b2 :: rest)

def observeOne (v : Nat) (bs : List Bucket) : List Bucket :=
  bs.map (fun b => if v ≤ b.le then { b with count := b.count + 1 } else b)

def observeAll (vs : List Nat) (bs : List Bucket) : List Bucket :=
  vs.foldl (fun acc v => observeOne v acc) bs

def Statement : Prop :=
  ∀ (bs : List Bucket) (vs : List Nat),
    boundsSorted bs ->
    countsSorted bs ->
    let bf := observeAll vs bs
    boundsSorted bf ∧ countsSorted bf

end Autoprize
