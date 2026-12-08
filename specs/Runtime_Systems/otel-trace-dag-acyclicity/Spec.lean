namespace Autoprize

structure SpanEdge where
  childId  : Nat
  parentId : Nat

inductive Ancestor (edges : List SpanEdge) : Nat -> Nat -> Prop where
  | direct {c p : Nat} : { childId := c, parentId := p } ∈ edges -> Ancestor edges c p
  | trans {a b c : Nat} : Ancestor edges a b -> Ancestor edges b c -> Ancestor edges a c

def wellOrdered (edges : List SpanEdge) : Prop :=
  ∀ e, e ∈ edges -> e.parentId < e.childId

def Statement : Prop :=
  ∀ (edges : List SpanEdge),
    wellOrdered edges ->
    (∀ a b, Ancestor edges a b -> b < a) ∧
    (∀ a, ¬ Ancestor edges a a)

end Autoprize
