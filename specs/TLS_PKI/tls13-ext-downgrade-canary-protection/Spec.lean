namespace Autoprize

def canary12 : List UInt8 := [0x44, 0x4F, 0x57, 0x4E, 0x47, 0x52, 0x44, 0x01]
def canary11 : List UInt8 := [0x44, 0x4F, 0x57, 0x4E, 0x47, 0x52, 0x44, 0x00]

def hasDowngradeCanary (serverRandom : List UInt8) : Bool :=
  let tail8 := serverRandom.drop (serverRandom.length - 8)
  (tail8 == canary12) || (tail8 == canary11)

def acceptNegotiatedVersion (ver : Nat) (serverRandom : List UInt8) : Bool :=
  if ver == 0x0304 then true
  else !hasDowngradeCanary serverRandom

def Statement : Prop :=
  ∀ (ver : Nat) (rand24 : List UInt8),
    rand24.length = 24 →
    ver ≠ 0x0304 →
    acceptNegotiatedVersion ver (rand24 ++ canary12) = false ∧
    acceptNegotiatedVersion ver (rand24 ++ canary11) = false

end Autoprize