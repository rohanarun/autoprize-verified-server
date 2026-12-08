namespace Autoprize

structure TupleVer where
  xmin : Nat
  xmax : Option Nat

def verVisible (snap : Nat) (v : TupleVer) : Prop :=
  v.xmin ≤ snap ∧
  match v.xmax with
  | none => True
  | some d => snap < d

def ValidChain : List TupleVer → Prop
  | [] => True
  | [v] => match v.xmax with | none => True | some d => v.xmin ≤ d
  | v1 :: v2 :: rest =>
      v1.xmax = some v2.xmin ∧ v1.xmin ≤ v2.xmin ∧ ValidChain (v2 :: rest)

def Statement : Prop :=
  ∀ (chain : List TupleVer) (snap i j : Nat)
    (hi : i < chain.length) (hj : j < chain.length),
    ValidChain chain →
    verVisible snap (chain[i]'hi) →
    verVisible snap (chain[j]'hj) →
    i = j

end Autoprize