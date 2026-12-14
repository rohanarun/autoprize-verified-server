/-
  Server/Crypto/Sha256.lean — Executable FIPS 180-4 SHA-256, RFC 2104 HMAC-SHA256,
  and RFC 5869 HKDF-SHA256 over `ByteArray`, instantiating `Server.Contracts.CryptoSha256Contract`
  with zero `sorry`, zero `native_decide`, and zero custom axioms.
-/

import Server.Contracts

namespace Server.Crypto.Sha256

def rotr32 (x : UInt32) (n : UInt32) : UInt32 :=
  (x >>> n) ||| (x <<< (32 - n))

def ch (x y z : UInt32) : UInt32 := (x &&& y) ^^^ ((~~~x) &&& z)
def maj (x y z : UInt32) : UInt32 := (x &&& y) ^^^ (x &&& z) ^^^ (y &&& z)
def bsig0 (x : UInt32) : UInt32 := rotr32 x 2 ^^^ rotr32 x 13 ^^^ rotr32 x 22
def bsig1 (x : UInt32) : UInt32 := rotr32 x 6 ^^^ rotr32 x 11 ^^^ rotr32 x 25
def ssig0 (x : UInt32) : UInt32 := rotr32 x 7 ^^^ rotr32 x 18 ^^^ (x >>> 3)
def ssig1 (x : UInt32) : UInt32 := rotr32 x 17 ^^^ rotr32 x 19 ^^^ (x >>> 10)

def kTable : Array UInt32 := #[
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
  0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
  0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
  0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
  0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
  0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
]

structure State where
  h0 : UInt32
  h1 : UInt32
  h2 : UInt32
  h3 : UInt32
  h4 : UInt32
  h5 : UInt32
  h6 : UInt32
  h7 : UInt32
  deriving DecidableEq, Repr

def initState : State :=
  ⟨0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
   0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19⟩

def readBE32 (b : ByteArray) (off : Nat) : UInt32 :=
  let b0 := (b.get! off).toUInt32
  let b1 := (b.get! (off + 1)).toUInt32
  let b2 := (b.get! (off + 2)).toUInt32
  let b3 := (b.get! (off + 3)).toUInt32
  (b0 <<< 24) ||| (b1 <<< 16) ||| (b2 <<< 8) ||| b3

def pushBE32 (arr : Array UInt8) (w : UInt32) : Array UInt8 :=
  arr.push ((w >>> 24).toUInt8)
     |>.push ((w >>> 16).toUInt8)
     |>.push ((w >>> 8).toUInt8)
     |>.push (w.toUInt8)

def expandSchedule (blk : ByteArray) (off : Nat) : Array UInt32 := Id.run do
  let mut w : Array UInt32 := Array.mkEmpty 64
  for i in [0:16] do
    w := w.push (readBE32 blk (off + 4 * i))
  for i in [16:64] do
    let w15 := w.getD (i - 15) 0
    let w2 := w.getD (i - 2) 0
    let w16 := w.getD (i - 16) 0
    let w7 := w.getD (i - 7) 0
    w := w.push (ssig1 w2 + w7 + ssig0 w15 + w16)
  return w

def compressBlock (st : State) (blk : ByteArray) (off : Nat) : State := Id.run do
  let w := expandSchedule blk off
  let mut a := st.h0
  let mut b := st.h1
  let mut c := st.h2
  let mut d := st.h3
  let mut e := st.h4
  let mut f := st.h5
  let mut g := st.h6
  let mut h := st.h7
  for i in [0:64] do
    let t1 := h + bsig1 e + ch e f g + kTable.getD i 0 + w.getD i 0
    let t2 := bsig0 a + maj a b c
    h := g
    g := f
    f := e
    e := d + t1
    d := c
    c := b
    b := a
    a := t1 + t2
  return ⟨st.h0 + a, st.h1 + b, st.h2 + c, st.h3 + d,
          st.h4 + e, st.h5 + f, st.h6 + g, st.h7 + h⟩

def padMessage (msg : ByteArray) : ByteArray := Id.run do
  let bitLen : UInt64 := (msg.size.toUInt64) * 8
  let rem := (msg.size + 1) % 64
  let zeroPad := if rem ≤ 56 then 56 - rem else 120 - rem
  let mut out : Array UInt8 := msg.data.push 0x80
  for _ in [0:zeroPad] do
    out := out.push 0x00
  for i in [0:8] do
    let shift : UInt64 := ((7 - i) * 8).toUInt64
    out := out.push (((bitLen >>> shift) &&& 0xff).toUInt8)
  return ByteArray.mk out

def compressAll (padded : ByteArray) : State := Id.run do
  let blocks := padded.size / 64
  let mut st := initState
  for i in [0:blocks] do
    st := compressBlock st padded (i * 64)
  return st

def stateToBytes (st : State) : ByteArray :=
  let a0 : Array UInt8 := #[
    (st.h0 >>> 24).toUInt8, (st.h0 >>> 16).toUInt8, (st.h0 >>> 8).toUInt8, st.h0.toUInt8,
    (st.h1 >>> 24).toUInt8, (st.h1 >>> 16).toUInt8, (st.h1 >>> 8).toUInt8, st.h1.toUInt8,
    (st.h2 >>> 24).toUInt8, (st.h2 >>> 16).toUInt8, (st.h2 >>> 8).toUInt8, st.h2.toUInt8,
    (st.h3 >>> 24).toUInt8, (st.h3 >>> 16).toUInt8, (st.h3 >>> 8).toUInt8, st.h3.toUInt8,
    (st.h4 >>> 24).toUInt8, (st.h4 >>> 16).toUInt8, (st.h4 >>> 8).toUInt8, st.h4.toUInt8,
    (st.h5 >>> 24).toUInt8, (st.h5 >>> 16).toUInt8, (st.h5 >>> 8).toUInt8, st.h5.toUInt8,
    (st.h6 >>> 24).toUInt8, (st.h6 >>> 16).toUInt8, (st.h6 >>> 8).toUInt8, st.h6.toUInt8,
    (st.h7 >>> 24).toUInt8, (st.h7 >>> 16).toUInt8, (st.h7 >>> 8).toUInt8, st.h7.toUInt8
  ]
  ByteArray.mk a0

def sha256 (msg : ByteArray) : ByteArray :=
  stateToBytes (compressAll (padMessage msg))

theorem stateToBytes_size (st : State) : (stateToBytes st).size = 32 := rfl

theorem sha256_size (msg : ByteArray) : (sha256 msg).size = 32 :=
  stateToBytes_size _

-- RFC 2104 HMAC-SHA256
def hmacKeyBlock (key : ByteArray) : ByteArray :=
  let k0 := if key.size > 64 then sha256 key else key
  let padLen := 64 - k0.size
  ByteArray.mk (k0.data ++ Array.replicate padLen (0 : UInt8))

def xorPad (blk : ByteArray) (padByte : UInt8) : ByteArray :=
  ByteArray.mk (blk.data.map (· ^^^ padByte))

def hmacSha256 (key msg : ByteArray) : ByteArray :=
  let kb := hmacKeyBlock key
  let ipad := xorPad kb 0x36
  let opad := xorPad kb 0x5c
  let inner := sha256 (ByteArray.mk (ipad.data ++ msg.data))
  sha256 (ByteArray.mk (opad.data ++ inner.data))

theorem hmacSha256_size (key msg : ByteArray) : (hmacSha256 key msg).size = 32 :=
  sha256_size _

-- RFC 5869 HKDF-SHA256
def hkdfExtract (salt ikm : ByteArray) : ByteArray :=
  let s := if salt.size == 0 then ByteArray.mk (Array.replicate 32 (0 : UInt8)) else salt
  hmacSha256 s ikm

theorem hkdfExtract_size (salt ikm : ByteArray) : (hkdfExtract salt ikm).size = 32 :=
  hmacSha256_size _ _

def hkdfExpandBlocks (prk info : ByteArray) : Nat → ByteArray → Array UInt8 → Array UInt8
  | 0, _, acc => acc
  | n + 1, prev, acc =>
    let idx := (acc.size / 32) + 1
    let inp := ByteArray.mk (prev.data ++ info.data ++ #[UInt8.ofNat idx])
    let t := hmacSha256 prk inp
    hkdfExpandBlocks prk info n t (acc ++ t.data)

theorem hkdfExpandBlocks_size (prk info : ByteArray) (n : Nat) (prev : ByteArray) (acc : Array UInt8) :
    (hkdfExpandBlocks prk info n prev acc).size = acc.size + 32 * n := by
  induction n generalizing prev acc with
  | zero => simp [hkdfExpandBlocks]
  | succ k ih =>
    unfold hkdfExpandBlocks
    rw [ih]
    have ht : (hmacSha256 prk (ByteArray.mk (prev.data ++ info.data ++ #[UInt8.ofNat (acc.size / 32 + 1)]))).data.size = 32 :=
      hmacSha256_size _ _
    simp only [Array.size_append, ht]
    omega

def hkdfExpand (prk info : ByteArray) (len : Nat) : ByteArray :=
  let nBlocks := (len + 31) / 32
  let okm := hkdfExpandBlocks prk info nBlocks ByteArray.empty #[]
  ByteArray.mk (okm.extract 0 len)

theorem hkdfExpand_size (prk info : ByteArray) (len : Nat) (_hlen : len ≤ 255 * 32) :
    (hkdfExpand prk info len).size = len := by
  unfold hkdfExpand
  simp only [ByteArray.size, Array.size_extract]
  rw [hkdfExpandBlocks_size]
  simp only [Array.size_empty]
  omega

-- Hex encoding utility for wire endpoints
def hexNibble (n : Nat) : Char :=
  if n < 10 then Char.ofNat (48 + n) else Char.ofNat (87 + n)

def toHex (b : ByteArray) : String := Id.run do
  let mut s := ""
  for i in [0:b.size] do
    let v := (b.get! i).toNat
    s := s.push (hexNibble (v / 16))
    s := s.push (hexNibble (v % 16))
  return s

-- Constant-time equality over ByteArrays
def ctEq (a b : ByteArray) : Bool :=
  if a.size != b.size then false
  else Id.run do
    let mut diff : UInt8 := 0
    for i in [0:a.size] do
      diff := diff ||| (a.get! i ^^^ b.get! i)
    return diff == 0

/-- Verified instantiation of `Server.Contracts.CryptoSha256Contract`. -/
def contract : Server.Contracts.CryptoSha256Contract := {
  sha256 := sha256
  hmacSha256 := hmacSha256
  hkdfExtract := hkdfExtract
  hkdfExpand := hkdfExpand
  sha256_size := sha256_size
  hmac_size := hmacSha256_size
  hkdf_extract_size := hkdfExtract_size
  hkdf_expand_size := hkdfExpand_size
}

end Server.Crypto.Sha256
