/-
  Server/Crypto/ChaCha20Poly1305.lean — Executable RFC 8439 ChaCha20-Poly1305 AEAD
  over `ByteArray` (zero `sorry`, zero `native_decide`, zero custom axioms).
-/

import Server.Crypto.Sha256

namespace Server.Crypto.ChaCha20Poly1305

def rotl32 (x : UInt32) (n : UInt32) : UInt32 :=
  (x <<< n) ||| (x >>> (32 - n))

def readLE32 (b : ByteArray) (off : Nat) : UInt32 :=
  let b0 := (b.get! off).toUInt32
  let b1 := (b.get! (off + 1)).toUInt32
  let b2 := (b.get! (off + 2)).toUInt32
  let b3 := (b.get! (off + 3)).toUInt32
  b0 ||| (b1 <<< 8) ||| (b2 <<< 16) ||| (b3 <<< 24)

def pushLE32 (arr : Array UInt8) (w : UInt32) : Array UInt8 :=
  arr.push (w.toUInt8)
     |>.push ((w >>> 8).toUInt8)
     |>.push ((w >>> 16).toUInt8)
     |>.push ((w >>> 24).toUInt8)

def qroundArr (st : Array UInt32) (ia ib ic id : Nat) : Array UInt32 :=
  let a := st.getD ia 0
  let b := st.getD ib 0
  let c := st.getD ic 0
  let d := st.getD id 0
  let a := a + b; let d := rotl32 (d ^^^ a) 16
  let c := c + d; let b := rotl32 (b ^^^ c) 12
  let a := a + b; let d := rotl32 (d ^^^ a) 8
  let c := c + d; let b := rotl32 (b ^^^ c) 7
  st.set! ia a |>.set! ib b |>.set! ic c |>.set! id d

def chacha20Block (key nonce : ByteArray) (counter : UInt32) : ByteArray := Id.run do
  let init : Array UInt32 := #[
    0x61707865, 0x3320646e, 0x79622d32, 0x6b206574,
    readLE32 key 0, readLE32 key 4, readLE32 key 8, readLE32 key 12,
    readLE32 key 16, readLE32 key 20, readLE32 key 24, readLE32 key 28,
    counter, readLE32 nonce 0, readLE32 nonce 4, readLE32 nonce 8
  ]
  let mut st := init
  for _ in [0:10] do
    st := qroundArr st 0 4 8 12
    st := qroundArr st 1 5 9 13
    st := qroundArr st 2 6 10 14
    st := qroundArr st 3 7 11 15
    st := qroundArr st 0 5 10 15
    st := qroundArr st 1 6 11 12
    st := qroundArr st 2 7 8 13
    st := qroundArr st 3 4 9 14
  let mut out : Array UInt8 := Array.mkEmpty 64
  for i in [0:16] do
    out := pushLE32 out (st.getD i 0 + init.getD i 0)
  return ByteArray.mk out

def chacha20Keystream (key nonce : ByteArray) (counter : UInt32) (len : Nat) : ByteArray := Id.run do
  let mut out : Array UInt8 := Array.mkEmpty len
  let nBlocks := (len + 63) / 64
  for bi in [0:nBlocks] do
    let blk := chacha20Block key nonce (counter + bi.toUInt32)
    let start := bi * 64
    let takeN := min 64 (len - start)
    for j in [0:takeN] do
      out := out.push (blk.get! j)
  return ByteArray.mk out

def xorBytes (a b : ByteArray) : ByteArray :=
  ByteArray.mk (Array.ofFn (n := a.data.size) (fun i => a.data[i.val] ^^^ b.get! i.val))

theorem xorBytes_size (a b : ByteArray) : (xorBytes a b).size = a.size := by
  unfold xorBytes
  exact Array.size_ofFn

theorem u8_xor_cancel (x y : UInt8) : (x ^^^ y) ^^^ y = x := by
  apply UInt8.eq_of_toBitVec_eq
  simp [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]

theorem xorBytes_involution (a b : ByteArray) :
    xorBytes (xorBytes a b) b = a := by
  apply ByteArray.ext
  apply Array.ext
  · simp only [xorBytes, Array.size_ofFn]
  · intro i h1 h2
    simp only [xorBytes, Array.getElem_ofFn]
    exact u8_xor_cancel a.data[i] (b.get! i)

def chacha20Xor (key nonce : ByteArray) (counter : UInt32) (msg : ByteArray) : ByteArray :=
  xorBytes msg (chacha20Keystream key nonce counter msg.size)

theorem chacha20Xor_size (key nonce msg : ByteArray) (ctr : UInt32) :
    (chacha20Xor key nonce ctr msg).size = msg.size :=
  xorBytes_size _ _

theorem chacha20Xor_involution (key nonce msg : ByteArray) (ctr : UInt32) :
    chacha20Xor key nonce ctr (chacha20Xor key nonce ctr msg) = msg := by
  unfold chacha20Xor
  rw [xorBytes_size]
  exact xorBytes_involution _ _

-- RFC 8439 Poly1305 MAC over GF(2^130 - 5)
def p1305 : Nat := (1 <<< 130) - 5

def decodeLE (b : ByteArray) (off len : Nat) : Nat := Id.run do
  let mut acc : Nat := 0
  for i in [0:len] do
    let byte := if off + i < b.size then (b.get! (off + i)).toNat else 0
    acc := acc + (byte <<< (8 * i))
  return acc

def clampR (key : ByteArray) : Nat :=
  let raw := decodeLE key 0 16
  raw &&& 0x0ffffffc0ffffffc0ffffffc0fffffff

def poly1305Mac (otk msg : ByteArray) : ByteArray := Id.run do
  let r := clampR otk
  let s := decodeLE otk 16 16
  let mut acc : Nat := 0
  let nBlocks := (msg.size + 15) / 16
  for bi in [0:nBlocks] do
    let off := bi * 16
    let len := min 16 (msg.size - off)
    let n := decodeLE msg off len + (1 <<< (8 * len))
    acc := ((acc + n) * r) % p1305
  let tag := (acc + s) % (1 <<< 128)
  return ByteArray.mk (Array.ofFn (n := 16) (fun i => UInt8.ofNat ((tag >>> (8 * i.val)) % 256)))

def pad16 (n : Nat) : Array UInt8 :=
  let rem := n % 16
  if rem == 0 then #[] else Array.replicate (16 - rem) (0 : UInt8)

def encodeLE64 (n : Nat) : Array UInt8 :=
  Array.ofFn (n := 8) (fun i => UInt8.ofNat ((n >>> (8 * i.val)) % 256))

def aeadPolyInput (aad ct : ByteArray) : ByteArray :=
  ByteArray.mk (aad.data ++ pad16 aad.size ++ ct.data ++ pad16 ct.size ++ encodeLE64 aad.size ++ encodeLE64 ct.size)

def aeadSeal (key nonce aad pt : ByteArray) : ByteArray × ByteArray :=
  let otk := chacha20Block key nonce 0
  let ct := chacha20Xor key nonce 1 pt
  let tag := poly1305Mac otk (aeadPolyInput aad ct)
  (ct, tag)

def aeadOpen (key nonce aad ct tag : ByteArray) : Option ByteArray :=
  let otk := chacha20Block key nonce 0
  let expected := poly1305Mac otk (aeadPolyInput aad ct)
  if expected == tag then
    some (chacha20Xor key nonce 1 ct)
  else none

theorem aead_roundtrip (key nonce aad pt : ByteArray) :
    let (ct, tag) := aeadSeal key nonce aad pt
    aeadOpen key nonce aad ct tag = some pt := by
  unfold aeadSeal aeadOpen
  simp [chacha20Xor_involution]

theorem aead_tamper_rejected (key nonce aad ct tag : ByteArray)
    (hbad : poly1305Mac (chacha20Block key nonce 0) (aeadPolyInput aad ct) ≠ tag) :
    aeadOpen key nonce aad ct tag = none := by
  unfold aeadOpen
  have hbeq : (poly1305Mac (chacha20Block key nonce 0) (aeadPolyInput aad ct) == tag) = false :=
    beq_false_of_ne hbad
  simp [hbeq]

end Server.Crypto.ChaCha20Poly1305
