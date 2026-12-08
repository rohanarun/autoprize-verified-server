namespace Autoprize

inductive Path (edge : Nat -> Nat -> Prop) : Nat -> Nat -> Prop where
  | single {a b : Nat} : edge a b -> Path edge a b
  | cons {a b c : Nat} : edge a b -> Path edge b c -> Path edge a c

def Statement : Prop :=
  ∀ (edge : Nat -> Nat -> Prop),
    (∀ a b, edge a b -> b < a) ->
    ∀ x, ¬ Path edge x x

end Autoprize
