namespace Autoprize

def zeroLast8 (r : List UInt8) : List UInt8 :=
  r.take 24 ++ List.replicate 8 0

def setLast8 (r conf : List UInt8) : List UInt8 :=
  r.take 24 ++ conf

def Statement : Prop :=
  ∀ (r conf : List UInt8),
    r.length = 32 →
    conf.length = 8 →
    (setLast8 r conf).length = 32 ∧
    zeroLast8 (setLast8 r conf) = zeroLast8 r

end Autoprize