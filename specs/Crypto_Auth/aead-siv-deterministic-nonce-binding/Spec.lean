namespace Autoprize

structure SivScheme where
  s2v : List Nat → List Nat → Nat
  s2v_inj : ∀ a1 p1 a2 p2, s2v a1 p1 = s2v a2 p2 → a1 = a2 ∧ p1 = p2
  ctr : Nat → List Nat → List Nat
  ctr_inv : ∀ iv xs, ctr iv (ctr iv xs) = xs

def sivEncrypt (S : SivScheme) (aad pt : List Nat) : Nat × List Nat :=
  let iv := S.s2v aad pt
  (iv, S.ctr iv pt)

def sivDecrypt (S : SivScheme) (aad : List Nat) (iv : Nat) (ct : List Nat) : Option (List Nat) :=
  let pt := S.ctr iv ct
  if S.s2v aad pt = iv then some pt else none

def Statement : Prop :=
  ∀ (S : SivScheme) (aad1 aad2 pt1 pt2 : List Nat),
    ((sivEncrypt S aad1 pt1).1 = (sivEncrypt S aad2 pt2).1 → (aad1 = aad2 ∧ pt1 = pt2)) ∧
    sivDecrypt S aad1 (sivEncrypt S aad1 pt1).1 (sivEncrypt S aad1 pt1).2 = some pt1 ∧
    (aad1 ≠ aad2 →
      sivDecrypt S aad2 (sivEncrypt S aad1 pt1).1 (sivEncrypt S aad1 pt1).2 = none)

end Autoprize