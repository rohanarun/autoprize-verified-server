namespace Autoprize

structure FoDecaps where
  reenc : List UInt8 → List UInt8
  kBar : List UInt8 → List UInt8
  rejectKdf : List UInt8 → List UInt8 → List UInt8
  kBar_len : ∀ ct, (kBar ct).length = 32
  reject_len : ∀ z ct, (rejectKdf z ct).length = 32

def mlkemDecaps (F : FoDecaps) (z ct : List UInt8) : List UInt8 :=
  if F.reenc ct = ct then F.kBar ct else F.rejectKdf z ct

def Statement : Prop :=
  ∀ (F : FoDecaps) (z ct : List UInt8),
    (mlkemDecaps F z ct).length = 32 ∧
    (F.reenc ct = ct → mlkemDecaps F z ct = F.kBar ct) ∧
    (F.reenc ct ≠ ct → mlkemDecaps F z ct = F.rejectKdf z ct)

end Autoprize