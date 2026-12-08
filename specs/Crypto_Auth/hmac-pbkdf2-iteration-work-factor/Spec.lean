namespace Autoprize

def pbkdf2Work (c dkLen hlen : Nat) : Nat :=
  c * ((dkLen + hlen - 1) / hlen)

def Statement : Prop :=
  ∀ c1 c2 d1 d2 hlen : Nat,
    0 < hlen →
    (0 < d1 → c1 ≤ pbkdf2Work c1 d1 hlen) ∧
    (c1 ≤ c2 → d1 ≤ d2 → pbkdf2Work c1 d1 hlen ≤ pbkdf2Work c2 d2 hlen)

end Autoprize