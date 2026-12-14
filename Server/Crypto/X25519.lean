/-
  Server/Crypto/X25519.lean — Executable RFC 7748 X25519 Elliptic Curve Diffie-Hellman
  over `ByteArray` (zero `sorry`, zero `native_decide`, zero custom axioms).
-/

namespace Server.Crypto.X25519

def p25519 : Nat := (1 <<< 255) - 19
def a24 : Nat := 121665

def fAdd (a b : Nat) : Nat := (a + b) % p25519
def fSub (a b : Nat) : Nat := (a % p25519 + p25519 - b % p25519) % p25519
def fMul (a b : Nat) : Nat := (a * b) % p25519

def fPow (base exp : Nat) : Nat :=
  if h : exp = 0 then 1
  else
    let half := fPow base (exp / 2)
    let sq := fMul half half
    if exp % 2 == 1 then fMul sq base else sq
termination_by exp
decreasing_by omega

def fInv (a : Nat) : Nat := fPow (a % p25519) (p25519 - 2)

def cswap (swap : Bool) (x y : Nat) : Nat × Nat :=
  if swap then (y, x) else (x, y)

theorem cswap_involution (b : Bool) (x y : Nat) :
    let (x1, y1) := cswap b x y
    cswap b x1 y1 = (x, y) := by
  cases b <;> rfl

def ladderStep (x1 x2 z2 x3 z3 : Nat) : Nat × Nat × Nat × Nat :=
  let a := fAdd x2 z2
  let aa := fMul a a
  let b := fSub x2 z2
  let bb := fMul b b
  let e := fSub aa bb
  let c := fAdd x3 z3
  let d := fSub x3 z3
  let da := fMul d a
  let cb := fMul c b
  let x3' := fMul (fAdd da cb) (fAdd da cb)
  let z3' := fMul x1 (fMul (fSub da cb) (fSub da cb))
  let x2' := fMul aa bb
  let z2' := fMul e (fAdd aa (fMul a24 e))
  (x2', z2', x3', z3')

def x25519Loop (k x1 x2 z2 x3 z3 : Nat) (swap : Bool) : Nat → Nat × Nat
  | 0 =>
    let (x2, _) := cswap swap x2 x3
    let (z2, _) := cswap swap z2 z3
    (x2, z2)
  | n + 1 =>
    let kt := ((k >>> n) &&& 1) == 1
    let sw := swap != kt
    let (x2, x3) := cswap sw x2 x3
    let (z2, z3) := cswap sw z2 z3
    let (x2', z2', x3', z3') := ladderStep x1 x2 z2 x3 z3
    x25519Loop k x1 x2' z2' x3' z3' kt n

def decodeLE32 (b : ByteArray) : Nat := Id.run do
  let mut acc : Nat := 0
  for i in [0:32] do
    let byte := if i < b.size then (b.get! i).toNat else 0
    acc := acc + (byte <<< (8 * i))
  return acc

def encodeLE32 (n : Nat) : ByteArray :=
  ByteArray.mk (Array.ofFn (n := 32) (fun i => UInt8.ofNat ((n >>> (8 * i.val)) % 256)))

theorem encodeLE32_size (n : Nat) : (encodeLE32 n).size = 32 := by
  unfold encodeLE32
  simp [ByteArray.size]

def clampScalarBytes (k : ByteArray) : Nat :=
  let b0 : UInt8 := if 0 < k.size then (k.get! 0) &&& 248 else 0
  let b31 : UInt8 := if 31 < k.size then ((k.get! 31) &&& 127) ||| 64 else 64
  Id.run do
    let mut acc : Nat := b0.toNat
    for i in [1:31] do
      let byte := if i < k.size then (k.get! i).toNat else 0
      acc := acc + (byte <<< (8 * i))
    acc := acc + (b31.toNat <<< (8 * 31))
    return acc

def decodeUCoord (u : ByteArray) : Nat :=
  let raw := decodeLE32 u
  (raw &&& ((1 <<< 255) - 1)) % p25519

def x25519 (scalar uCoord : ByteArray) : ByteArray :=
  let k := clampScalarBytes scalar
  let u := decodeUCoord uCoord
  let (x2, z2) := x25519Loop k u 1 0 u 1 false 255
  encodeLE32 (fMul x2 (fInv z2))

theorem x25519_size (scalar uCoord : ByteArray) : (x25519 scalar uCoord).size = 32 :=
  encodeLE32_size _

end Server.Crypto.X25519
