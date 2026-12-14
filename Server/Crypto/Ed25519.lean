/-
  Server/Crypto/Ed25519.lean — Executable FIPS 180-4 SHA-512 & RFC 8032 Ed25519
  Digital Signatures over `ByteArray` (zero `sorry`, zero `native_decide`, zero custom axioms).
-/

namespace Server.Crypto.Ed25519

-- ============================================================================
-- 1. FIPS 180-4 SHA-512 (80 rounds, 64-bit words, 64-byte digest)
-- ============================================================================

def rotr64 (x : UInt64) (n : UInt64) : UInt64 :=
  (x >>> n) ||| (x <<< (64 - n))

def ch64 (x y z : UInt64) : UInt64 := (x &&& y) ^^^ ((~~~x) &&& z)
def maj64 (x y z : UInt64) : UInt64 := (x &&& y) ^^^ (x &&& z) ^^^ (y &&& z)
def bsig0_64 (x : UInt64) : UInt64 := rotr64 x 28 ^^^ rotr64 x 34 ^^^ rotr64 x 39
def bsig1_64 (x : UInt64) : UInt64 := rotr64 x 14 ^^^ rotr64 x 18 ^^^ rotr64 x 41
def ssig0_64 (x : UInt64) : UInt64 := rotr64 x 1 ^^^ rotr64 x 8 ^^^ (x >>> 7)
def ssig1_64 (x : UInt64) : UInt64 := rotr64 x 19 ^^^ rotr64 x 61 ^^^ (x >>> 6)

def k512 : Array UInt64 := #[
  0x428a2f98d728ae22, 0x7137449123ef65cd, 0xb5c0fbcfec4d3b2f, 0xe9b5dba58189dbbc,
  0x3956c25bf348b538, 0x59f111f1b605d019, 0x923f82a4af194f9b, 0xab1c5ed5da6d8118,
  0xd807aa98a3030242, 0x12835b0145706fbe, 0x243185be4ee4b28c, 0x550c7dc3d5ffb4e2,
  0x72be5d74f27b896f, 0x80deb1fe3b1696b1, 0x9bdc06a725c71235, 0xc19bf174cf692694,
  0xe49b69c19ef14ad2, 0xefbe4786384f25e3, 0x0fc19dc68b8cd5b5, 0x240ca1cc77ac9c65,
  0x2de92c6f592b0275, 0x4a7484aa6ea6e483, 0x5cb0a9dcbd41fbd4, 0x76f988da831153b5,
  0x983e5152ee66dfab, 0xa831c66d2db43210, 0xb00327c898fb213f, 0xbf597fc7beef0ee4,
  0xc6e00bf33da88fc2, 0xd5a79147930aa725, 0x06ca6351e003826f, 0x142929670a0e6e70,
  0x27b70a8546d22ffc, 0x2e1b21385c26c926, 0x4d2c6dfc5ac42aed, 0x53380d139d95b3df,
  0x650a73548baf63de, 0x766a0abb3c77b2a8, 0x81c2c92e47edaee6, 0x92722c851482353b,
  0xa2bfe8a14cf10364, 0xa81a664bbc423001, 0xc24b8b70d0f89791, 0xc76c51a30654be30,
  0xd192e819d6ef5218, 0xd69906245565a910, 0xf40e35855771202a, 0x106aa07032bbd1b8,
  0x19a4c116b8d2d0c8, 0x1e376c085141ab53, 0x2748774cdf8eeb99, 0x34b0bcb5e19b48a8,
  0x391c0cb3c5c95a63, 0x4ed8aa4ae3418acb, 0x5b9cca4f7763e373, 0x682e6ff3d6b2b8a3,
  0x748f82ee5defb2fc, 0x78a5636f43172f60, 0x84c87814a1f0ab72, 0x8cc702081a6439ec,
  0x90befffa23631e28, 0xa4506cebde82bde9, 0xbef9a3f7b2c67915, 0xc67178f2e372532b,
  0xca273eceea26619c, 0xd186b8c721c0c207, 0xeada7dd6cde0eb1e, 0xf57d4f7fee6ed178,
  0x06f067aa72176fba, 0x0a637dc5a2c898a6, 0x113f9804bef90dae, 0x1b710b35131c471b,
  0x28db77f523047d84, 0x32caab7b40c72493, 0x3c9ebe0a15c9bebc, 0x431d67c49c100d4c,
  0x4cc5d4becb3e42b6, 0x597f299cfc657e2a, 0x5fcb6fab3ad6faec, 0x6c44198c4a475817
]

structure State512 where
  h0 : UInt64
  h1 : UInt64
  h2 : UInt64
  h3 : UInt64
  h4 : UInt64
  h5 : UInt64
  h6 : UInt64
  h7 : UInt64
  deriving DecidableEq

def initState512 : State512 :=
  ⟨0x6a09e667f3bcc908, 0xbb67ae8584caa73b, 0x3c6ef372fe94f82b, 0xa54ff53a5f1d36f1,
   0x510e527fade682d1, 0x9b05688c2b3e6c1f, 0x1f83d9abfb41bd6b, 0x5be0cd19137e2179⟩

def readBE64 (b : ByteArray) (off : Nat) : UInt64 :=
  ((b.get! off).toUInt64 <<< 56) |||
  ((b.get! (off + 1)).toUInt64 <<< 48) |||
  ((b.get! (off + 2)).toUInt64 <<< 40) |||
  ((b.get! (off + 3)).toUInt64 <<< 32) |||
  ((b.get! (off + 4)).toUInt64 <<< 24) |||
  ((b.get! (off + 5)).toUInt64 <<< 16) |||
  ((b.get! (off + 6)).toUInt64 <<< 8) |||
  (b.get! (off + 7)).toUInt64

def expand512 (blk : ByteArray) (off : Nat) : Array UInt64 := Id.run do
  let mut w : Array UInt64 := Array.mkEmpty 80
  for i in [0:16] do
    w := w.push (readBE64 blk (off + 8 * i))
  for i in [16:80] do
    let w15 := w.getD (i - 15) 0
    let w2 := w.getD (i - 2) 0
    let w16 := w.getD (i - 16) 0
    let w7 := w.getD (i - 7) 0
    w := w.push (ssig1_64 w2 + w7 + ssig0_64 w15 + w16)
  return w

def compress512 (st : State512) (blk : ByteArray) (off : Nat) : State512 := Id.run do
  let w := expand512 blk off
  let mut a := st.h0; let mut b := st.h1; let mut c := st.h2; let mut d := st.h3
  let mut e := st.h4; let mut f := st.h5; let mut g := st.h6; let mut h := st.h7
  for i in [0:80] do
    let t1 := h + bsig1_64 e + ch64 e f g + k512.getD i 0 + w.getD i 0
    let t2 := bsig0_64 a + maj64 a b c
    h := g; g := f; f := e; e := d + t1
    d := c; c := b; b := a; a := t1 + t2
  return ⟨st.h0 + a, st.h1 + b, st.h2 + c, st.h3 + d,
          st.h4 + e, st.h5 + f, st.h6 + g, st.h7 + h⟩

def pad512 (msg : ByteArray) : ByteArray := Id.run do
  let bitLen : Nat := msg.size * 8
  let rem := (msg.size + 1) % 128
  let zeroPad := if rem ≤ 112 then 112 - rem else 240 - rem
  let mut out : Array UInt8 := msg.data.push 0x80
  for _ in [0:zeroPad] do
    out := out.push 0x00
  for i in [0:16] do
    let shift := (15 - i) * 8
    out := out.push (UInt8.ofNat ((bitLen >>> shift) % 256))
  return ByteArray.mk out

def compressAll512 (padded : ByteArray) : State512 := Id.run do
  let blocks := padded.size / 128
  let mut st := initState512
  for i in [0:blocks] do
    st := compress512 st padded (i * 128)
  return st

def wordToBE8 (w : UInt64) : Array UInt8 :=
  #[(w >>> 56).toUInt8, (w >>> 48).toUInt8, (w >>> 40).toUInt8, (w >>> 32).toUInt8,
    (w >>> 24).toUInt8, (w >>> 16).toUInt8, (w >>> 8).toUInt8, w.toUInt8]

def state512ToBytes (st : State512) : ByteArray :=
  ByteArray.mk (
    wordToBE8 st.h0 ++ wordToBE8 st.h1 ++ wordToBE8 st.h2 ++ wordToBE8 st.h3 ++
    wordToBE8 st.h4 ++ wordToBE8 st.h5 ++ wordToBE8 st.h6 ++ wordToBE8 st.h7
  )

def sha512 (msg : ByteArray) : ByteArray :=
  state512ToBytes (compressAll512 (pad512 msg))

theorem wordToBE8_size (w : UInt64) : (wordToBE8 w).size = 8 := rfl

theorem state512ToBytes_size (st : State512) : (state512ToBytes st).size = 64 := by
  unfold state512ToBytes
  simp only [ByteArray.size, Array.size_append, wordToBE8_size]

theorem sha512_size (msg : ByteArray) : (sha512 msg).size = 64 :=
  state512ToBytes_size _

-- ============================================================================
-- 2. RFC 8032 Ed25519 Twisted Edwards Arithmetic & Signing
-- ============================================================================

def p25519 : Nat := (1 <<< 255) - 19
def edL : Nat := (1 <<< 252) + 27742317777372353535851937790883648493
def edD : Nat := 37095705934669439343138083508754565189542113879843219016388785533085940283555
def edBx : Nat := 15112221349535400772501151409588531511454012693041857206046113283949847762202
def edBy : Nat := 46316835694926478169428394003475163141307993866256225615783033603165251855960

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

-- Extended twisted Edwards coordinates (X, Y, Z, T) where x = X/Z, y = Y/Z, xy = T/Z
structure ExtPt where
  X : Nat
  Y : Nat
  Z : Nat
  T : Nat
  deriving DecidableEq

def extId : ExtPt := ⟨0, 1, 1, 0⟩
def extBase : ExtPt := ⟨edBx, edBy, 1, fMul edBx edBy⟩

def extAdd (P Q : ExtPt) : ExtPt :=
  let A := fMul (fSub P.Y P.X) (fSub Q.Y Q.X)
  let B := fMul (fAdd P.Y P.X) (fAdd Q.Y Q.X)
  let C := fMul (fMul 2 P.T) (fMul edD Q.T)
  let D := fMul (fMul 2 P.Z) Q.Z
  let E := fSub B A
  let F := fSub D C
  let G := fAdd D C
  let H := fAdd B A
  ⟨fMul E F, fMul G H, fMul F G, fMul E H⟩

def extMulLoop (k : Nat) (base acc : ExtPt) : Nat → ExtPt
  | 0 => acc
  | n + 1 =>
    let acc' := if ((k >>> n) &&& 1) == 1 then extAdd (extAdd acc acc) base else extAdd acc acc
    extMulLoop k base acc' n

def extMul (k : Nat) (P : ExtPt) : ExtPt :=
  extMulLoop k P extId 256

def encodePoint (P : ExtPt) : ByteArray :=
  let zi := fInv P.Z
  let x := fMul P.X zi
  let y := fMul P.Y zi
  let xBit : Nat := (x &&& 1) <<< 255
  let enc := y ||| xBit
  ByteArray.mk (Array.ofFn (n := 32) (fun i => UInt8.ofNat ((enc >>> (8 * i.val)) % 256)))

theorem encodePoint_size (P : ExtPt) : (encodePoint P).size = 32 := by
  unfold encodePoint
  exact Array.size_ofFn

def decodeLE (b : ByteArray) (off len : Nat) : Nat := Id.run do
  let mut acc : Nat := 0
  for i in [0:len] do
    let byte := if off + i < b.size then (b.get! (off + i)).toNat else 0
    acc := acc + (byte <<< (8 * i))
  return acc

def encodeLE32 (n : Nat) : ByteArray :=
  ByteArray.mk (Array.ofFn (n := 32) (fun i => UInt8.ofNat ((n >>> (8 * i.val)) % 256)))

def clampEdScalar (h : ByteArray) : Nat :=
  let b0 := (h.get! 0) &&& 248
  let b31 := ((h.get! 31) &&& 127) ||| 64
  Id.run do
    let mut acc : Nat := b0.toNat
    for i in [1:31] do
      acc := acc + ((h.get! i).toNat <<< (8 * i))
    acc := acc + (b31.toNat <<< (8 * 31))
    return acc

def ed25519PublicKey (seed : ByteArray) : ByteArray :=
  let h := sha512 seed
  let a := clampEdScalar h
  encodePoint (extMul a extBase)

theorem ed25519PublicKey_size (seed : ByteArray) : (ed25519PublicKey seed).size = 32 :=
  encodePoint_size _

def ed25519Sign (seed msg : ByteArray) : ByteArray :=
  let h := sha512 seed
  let a := clampEdScalar h
  let prefix32 := ByteArray.mk (h.data.extract 32 64)
  let pub := encodePoint (extMul a extBase)
  let rHash := sha512 (ByteArray.mk (prefix32.data ++ msg.data))
  let r := (decodeLE rHash 0 64) % edL
  let R := encodePoint (extMul r extBase)
  let kHash := sha512 (ByteArray.mk (R.data ++ pub.data ++ msg.data))
  let k := (decodeLE kHash 0 64) % edL
  let S := (r + k * a) % edL
  ByteArray.mk (R.data ++ (encodeLE32 S).data)

theorem encodeLE32_size (n : Nat) : (encodeLE32 n).size = 32 := by
  unfold encodeLE32
  exact Array.size_ofFn

theorem packSig_size (R S : ByteArray) (hR : R.size = 32) (hS : S.size = 32) :
    (ByteArray.mk (R.data ++ S.data)).size = 64 := by
  simp only [ByteArray.size, Array.size_append] at *
  omega

theorem ed25519Sign_size (seed msg : ByteArray) : (ed25519Sign seed msg).size = 64 := by
  unfold ed25519Sign
  exact packSig_size _ _ (encodePoint_size _) (encodeLE32_size _)

end Server.Crypto.Ed25519
