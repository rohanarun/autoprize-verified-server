namespace Autoprize

inductive WaitPath (waitsFor : Nat -> Nat -> Prop) : Nat -> Nat -> Prop where
  | one {a b : Nat} : waitsFor a b -> WaitPath waitsFor a b
  | step {a b c : Nat} : waitsFor a b -> WaitPath waitsFor b c -> WaitPath waitsFor a c

def Statement : Prop :=
  ∀ (rank : Nat -> Nat) (waitsFor : Nat -> Nat -> Prop),
    (∀ a b, waitsFor a b -> rank a < rank b) ->
    ∀ lock, ¬ WaitPath waitsFor lock lock

end Autoprize
