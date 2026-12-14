/-
  Server/Crypto/Tls13.lean — RFC 8446 TLS 1.3 HKDF-Expand-Label Key Schedule &
  ChaCha20-Poly1305 Record Protection Layer (zero `sorry`, zero custom axioms).
-/

import Server.Crypto.Sha256
import Server.Crypto.ChaCha20Poly1305

namespace Server.Crypto.Tls13

open Server.Crypto.Sha256 (sha256 hkdfExtract hkdfExpand)
open Server.Crypto.ChaCha20Poly1305 (aeadSeal aeadOpen aead_roundtrip)

def maxRecordPlaintext : Nat := 16384

-- RFC 8446 §7.1 HKDF-Expand-Label(Secret, Label, Context, Length)
def tls13ExpandLabel (secret : ByteArray) (label : String) (context : ByteArray) (len : Nat) : ByteArray :=
  let fullLabel := ("tls13 " ++ label).toUTF8
  let hkdfLabel := ByteArray.mk (
    #[UInt8.ofNat ((len / 256) % 256), UInt8.ofNat (len % 256), UInt8.ofNat fullLabel.size] ++
    fullLabel.data ++
    #[UInt8.ofNat context.size] ++
    context.data
  )
  hkdfExpand secret hkdfLabel len

def deriveSecret (secret : ByteArray) (label : String) (transcriptHash : ByteArray) : ByteArray :=
  tls13ExpandLabel secret label transcriptHash 32

-- RFC 8446 §5.3 Per-Record Nonce = static_iv XOR pad12(seq)
def seqTo12 (seq : UInt64) : ByteArray :=
  ByteArray.mk #[
    0, 0, 0, 0,
    ((seq >>> 56) &&& 0xff).toUInt8,
    ((seq >>> 48) &&& 0xff).toUInt8,
    ((seq >>> 40) &&& 0xff).toUInt8,
    ((seq >>> 32) &&& 0xff).toUInt8,
    ((seq >>> 24) &&& 0xff).toUInt8,
    ((seq >>> 16) &&& 0xff).toUInt8,
    ((seq >>> 8) &&& 0xff).toUInt8,
    (seq &&& 0xff).toUInt8
  ]

def recordNonce (iv : ByteArray) (seq : UInt64) : ByteArray :=
  let s := seqTo12 seq
  ByteArray.mk (Array.ofFn (n := 12) (fun i => iv.get! i.val ^^^ s.get! i.val))

def recordAad (cipherLen : Nat) : ByteArray :=
  ByteArray.mk #[
    0x17, 0x03, 0x03,
    UInt8.ofNat ((cipherLen / 256) % 256),
    UInt8.ofNat (cipherLen % 256)
  ]

-- RFC 8446 §5.2 TLSCiphertext: 5B header || encrypted(pt || ctype) || 16B tag
def encryptTls13Record (key iv : ByteArray) (seq : UInt64) (ctype : UInt8) (pt : ByteArray) : Option ByteArray :=
  if key.size == 32 && iv.size == 12 && pt.size ≤ maxRecordPlaintext then
    let inner := ByteArray.mk (pt.data.push ctype)
    let cipherLen := inner.size + 16
    let aad := recordAad cipherLen
    let nonce := recordNonce iv seq
    let (ct, tag) := aeadSeal key nonce aad inner
    some (ByteArray.mk (aad.data ++ ct.data ++ tag.data))
  else none

def decryptTls13Record (key iv : ByteArray) (seq : UInt64) (wire : ByteArray) : Option (UInt8 × ByteArray) :=
  if key.size == 32 && iv.size == 12 && wire.size ≥ 5 + 17 then
    let b0 := wire.get! 0
    let b1 := wire.get! 1
    let b2 := wire.get! 2
    let len := (wire.get! 3).toNat * 256 + (wire.get! 4).toNat
    if b0 == 0x17 && b1 == 0x03 && b2 == 0x03 && wire.size == 5 + len && len ≥ 17 then
      let aad := ByteArray.mk (wire.data.extract 0 5)
      let ctLen := len - 16
      let ct := ByteArray.mk (wire.data.extract 5 (5 + ctLen))
      let tag := ByteArray.mk (wire.data.extract (5 + ctLen) (5 + len))
      let nonce := recordNonce iv seq
      match aeadOpen key nonce aad ct tag with
      | some inner =>
        if inner.size ≥ 1 then
          let ctype := inner.get! (inner.size - 1)
          let pt := ByteArray.mk (inner.data.extract 0 (inner.size - 1))
          some (ctype, pt)
        else none
      | none => none
    else none
  else none

theorem tls13ExpandLabel_size (secret : ByteArray) (label : String) (ctx : ByteArray) (len : Nat)
    (hlen : len ≤ 255 * 32) :
    (tls13ExpandLabel secret label ctx len).size = len :=
  Server.Crypto.Sha256.hkdfExpand_size _ _ len hlen

theorem deriveSecret_size (secret : ByteArray) (label : String) (th : ByteArray) :
    (deriveSecret secret label th).size = 32 :=
  tls13ExpandLabel_size secret label th 32 (by omega)

end Server.Crypto.Tls13
