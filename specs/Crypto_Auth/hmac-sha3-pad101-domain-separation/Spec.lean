namespace Autoprize

def sha3Domain : UInt8 := 0x06
def shakeDomain : UInt8 := 0x1f
def finalPadBit : UInt8 := 0x80

def padFirstByte (dom : UInt8) (singleByte : Bool) : UInt8 :=
  if singleByte then dom ||| finalPadBit else dom

def Statement : Prop :=
  ∀ b1 b2 : Bool,
    padFirstByte sha3Domain b1 ≠ padFirstByte shakeDomain b2

end Autoprize