namespace Autoprize

def ctSelect (mask a b : UInt8) : UInt8 :=
  (a &&& mask) ||| (b &&& (~~~mask))

def Statement : Prop :=
  ∀ mask a b : UInt8,
    ctSelect 0xff a b = a ∧
    ctSelect 0x00 a b = b ∧
    ctSelect mask a a = a ∧
    ctSelect (~~~mask) a b = ctSelect mask b a

end Autoprize