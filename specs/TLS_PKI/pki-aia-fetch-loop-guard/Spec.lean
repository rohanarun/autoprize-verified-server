namespace Autoprize

def aiaFetch (issuerOf : Nat → Option Nat) (isRoot : Nat → Bool) :
    Nat → List Nat → Nat → List Nat
  | 0, _, cur => [cur]
  | fuel + 1, visited, cur =>
    if isRoot cur then [cur]
    else
      match issuerOf cur with
      | none => [cur]
      | some next =>
        if next ∈ cur :: visited then [cur]
        else cur :: aiaFetch issuerOf isRoot fuel (cur :: visited) next

def noDupList : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDupList xs

def Statement : Prop :=
  (∀ (issuerOf : Nat → Option Nat) (isRoot : Nat → Bool) (fuel cur : Nat) (visited : List Nat),
    (aiaFetch issuerOf isRoot fuel visited cur).length <= fuel + 1) ∧
  (∀ (issuerOf : Nat → Option Nat) (isRoot : Nat → Bool) (fuel cur : Nat) (visited : List Nat),
    (∀ x, x ∈ aiaFetch issuerOf isRoot fuel visited cur → x ∉ visited) →
    cur ∉ visited →
    noDupList (aiaFetch issuerOf isRoot fuel visited cur))

end Autoprize
