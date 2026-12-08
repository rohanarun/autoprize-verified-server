namespace Autoprize

inductive Step : Nat -> Nat -> Prop where
  | inc (c delta : Nat) : Step c (c + delta)

inductive MultiStep : Nat -> Nat -> Prop where
  | refl (c : Nat) : MultiStep c c
  | step {a b c : Nat} : Step a b -> MultiStep b c -> MultiStep a c

def Statement : Prop :=
  ∀ a b : Nat, MultiStep a b -> a ≤ b

end Autoprize
