namespace Autoprize

def ownerCount (n : Nat) (owns : Nat → Bool) : Nat :=
  (List.range n).countP owns

inductive OwnStep (n : Nat) : (Nat → Bool) → (Nat → Bool) → Prop
  | movePtr (owns : Nat → Bool) (src dst : Nat)
      (hSrc : src < n) (hDst : dst < n) (hOwns : owns src = true) :
      OwnStep n owns (fun i => if i == dst then true else if i == src then false else owns i)
  | dropPtr (owns : Nat → Bool) (src : Nat) (hOwns : owns src = true) :
      OwnStep n owns (fun i => if i == src then false else owns i)

inductive OwnReach (n : Nat) : (Nat → Bool) → (Nat → Bool) → Prop
  | refl (owns : Nat → Bool) : OwnReach n owns owns
  | step {o1 o2 o3 : Nat → Bool} : OwnReach n o1 o2 → OwnStep n o2 o3 → OwnReach n o1 o3

def Statement : Prop :=
  ∀ (n : Nat) (owns0 owns : Nat → Bool),
    ownerCount n owns0 ≤ 1 →
    OwnReach n owns0 owns →
    ownerCount n owns ≤ 1

end Autoprize