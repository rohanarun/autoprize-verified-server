namespace Autoprize

def ctSelect (mask a b : UInt8) : UInt8 :=
  (a &&& mask) ||| (b &&& (~~~mask))

def ctSwap (mask : UInt8) (p : UInt8 × UInt8) : UInt8 × UInt8 :=
  (ctSelect mask p.2 p.1, ctSelect mask p.1 p.2)

def Statement : Prop :=
  ∀ (mask a b : UInt8),
    ctSwap 0x00 (a, b) = (a, b) ∧
    ctSwap 0xff (a, b) = (b, a) ∧
    ((mask = 0x00 ∨ mask = 0xff) → ctSwap mask (ctSwap mask (a, b)) = (a, b))

end Autoprize