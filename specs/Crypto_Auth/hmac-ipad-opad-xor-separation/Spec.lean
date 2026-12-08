namespace Autoprize

def ipadByte : UInt8 := 0x36
def opadByte : UInt8 := 0x5c

def xorWithByte (k : List UInt8) (pad : UInt8) : List UInt8 :=
  k.map (fun b => b ^^^ pad)

def Statement : Prop :=
  ipadByte ^^^ opadByte = 0x6a ∧
  ∀ k : List UInt8,
    k.length > 0 →
    xorWithByte k ipadByte ≠ xorWithByte k opadByte

end Autoprize