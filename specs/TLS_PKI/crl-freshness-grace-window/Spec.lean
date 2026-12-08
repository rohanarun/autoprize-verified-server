namespace Autoprize

def crlFreshWithGrace (g now thisUpd nextUpd : Nat) : Prop :=
  thisUpd <= now + g ∧ now <= nextUpd + g

def Statement : Prop :=
  (∀ (g1 g2 now t n : Nat),
    g1 <= g2 → crlFreshWithGrace g1 now t n → crlFreshWithGrace g2 now t n) ∧
  (∀ (now t n : Nat),
    crlFreshWithGrace 0 now t n ↔ (t <= now ∧ now <= n))

end Autoprize
