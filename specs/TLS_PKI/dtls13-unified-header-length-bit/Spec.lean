namespace Autoprize

def encodeUnifiedHeader (c s l : Bool) (epochLow : Nat) : UInt8 :=
  let base : UInt8 := 0x20
  let cBit : UInt8 := if c then 0x10 else 0
  let sBit : UInt8 := if s then 0x08 else 0
  let lBit : UInt8 := if l then 0x04 else 0
  let eBits : UInt8 := UInt8.ofNat (epochLow % 4)
  base ||| cBit ||| sBit ||| lBit ||| eBits

def hasFixedTag (b : UInt8) : Bool := (b &&& 0xE0) == 0x20
def getC (b : UInt8) : Bool := (b &&& 0x10) != 0
def getS (b : UInt8) : Bool := (b &&& 0x08) != 0
def getL (b : UInt8) : Bool := (b &&& 0x04) != 0
def getEpochLow (b : UInt8) : Nat := (b &&& 0x03).toNat

def Statement : Prop :=
  ∀ (c s l : Bool) (e : Nat),
    let b := encodeUnifiedHeader c s l e
    hasFixedTag b = true ∧
    getC b = c ∧
    getS b = s ∧
    getL b = l ∧
    getEpochLow b = e % 4

end Autoprize