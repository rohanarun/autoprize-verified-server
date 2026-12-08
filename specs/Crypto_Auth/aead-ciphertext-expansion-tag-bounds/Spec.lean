namespace Autoprize

def tagLen : Nat := 16

structure AeadBox where
  computeTag : List UInt8 → List UInt8
  tag_len : ∀ pt, (computeTag pt).length = tagLen

def sealPacket (B : AeadBox) (pt : List UInt8) : List UInt8 :=
  pt ++ B.computeTag pt

def openPacket (B : AeadBox) (pkt : List UInt8) : Option (List UInt8) :=
  if pkt.length < tagLen then
    none
  else
    let ptLen := pkt.length - tagLen
    let pt := pkt.take ptLen
    let tag := pkt.drop ptLen
    if tag = B.computeTag pt then some pt else none

def Statement : Prop :=
  ∀ (B : AeadBox) (pt pkt : List UInt8),
    (sealPacket B pt).length = pt.length + tagLen ∧
    (pkt.length < tagLen → openPacket B pkt = none) ∧
    openPacket B (sealPacket B pt) = some pt

end Autoprize