namespace Autoprize

def foldTranscript (H : Nat -> Nat -> Nat) (init : Nat) : List Nat -> Nat
  | [] => init
  | m :: ms => foldTranscript H (H init m) ms

def Statement : Prop :=
  ∀ (H : Nat -> Nat -> Nat),
    (∀ a1 m1 a2 m2, H a1 m1 = H a2 m2 -> a1 = a2 ∧ m1 = m2) ->
    ∀ (init : Nat) (t1 t2 : List Nat),
      t1.length = t2.length ->
      foldTranscript H init t1 = foldTranscript H init t2 ->
      t1 = t2

end Autoprize
