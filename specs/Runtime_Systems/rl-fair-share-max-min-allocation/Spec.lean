namespace Autoprize

def allocList (share : Nat) : Nat -> List Nat -> List Nat
  | _, [] => []
  | rem, d :: ds =>
      let g := Nat.min d (Nat.min share rem)
      g :: allocList share (rem - g) ds

def listSum : List Nat -> Nat
  | [] => 0
  | x :: xs => x + listSum xs

def allLeShare (share : Nat) : List Nat -> Prop
  | [] => True
  | x :: xs => x ≤ share ∧ allLeShare share xs

def pairwiseLe : List Nat -> List Nat -> Prop
  | [], [] => True
  | x :: xs, y :: ys => x ≤ y ∧ pairwiseLe xs ys
  | _, _ => False

def Statement : Prop :=
  ∀ (share cap : Nat) (demands : List Nat),
    let grants := allocList share cap demands
    listSum grants ≤ cap ∧
    allLeShare share grants ∧
    pairwiseLe grants demands

end Autoprize
