namespace Autoprize

def verifyWebhook (M : Nat -> Nat -> Nat -> Nat) (secret ts body sig : Nat) : Bool :=
  decide (sig = M secret ts body)

def Statement : Prop :=
  ∀ (M : Nat -> Nat -> Nat -> Nat),
    (∀ s1 t1 b1 s2 t2 b2, M s1 t1 b1 = M s2 t2 b2 -> s1 = s2 ∧ t1 = t2 ∧ b1 = b2) ->
    ∀ s1 t1 b1 s2 t2 b2 sig,
      verifyWebhook M s1 t1 b1 sig = true ->
      verifyWebhook M s2 t2 b2 sig = true ->
      s1 = s2 ∧ t1 = t2 ∧ b1 = b2

end Autoprize
