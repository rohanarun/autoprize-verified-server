/-
  Server/Crypto/X509Der.lean — Executable ASN.1 DER Codec & Self-Signed X.509 v3
  Ed25519 Certificate Builder (zero `sorry`, zero `native_decide`, zero custom axioms).
-/

import Server.Crypto.Ed25519

namespace Server.Crypto.X509Der

open Server.Crypto.Ed25519 (ed25519PublicKey ed25519Sign)

def encodeDerLen (n : Nat) : Array UInt8 :=
  if n < 128 then
    #[UInt8.ofNat n]
  else if n < 256 then
    #[0x81, UInt8.ofNat n]
  else
    #[0x82, UInt8.ofNat ((n / 256) % 256), UInt8.ofNat (n % 256)]

def derTlv (tag : UInt8) (content : ByteArray) : ByteArray :=
  ByteArray.mk (#[tag] ++ encodeDerLen content.size ++ content.data)

def derSeq (items : List ByteArray) : ByteArray :=
  let body := items.foldl (fun acc b => acc ++ b.data) #[]
  derTlv 0x30 (ByteArray.mk body)

def derSet (items : List ByteArray) : ByteArray :=
  let body := items.foldl (fun acc b => acc ++ b.data) #[]
  derTlv 0x31 (ByteArray.mk body)

def derBitString (content : ByteArray) : ByteArray :=
  derTlv 0x03 (ByteArray.mk (#[0x00] ++ content.data))

def derIntPos (bytes : ByteArray) : ByteArray :=
  derTlv 0x02 bytes

-- OID 1.3.101.112 (id-Ed25519) -> 06 03 2b 65 70
def oidEd25519 : ByteArray :=
  derTlv 0x06 (ByteArray.mk #[0x2b, 0x65, 0x70])

def algIdEd25519 : ByteArray :=
  derSeq [oidEd25519]

-- OID 2.5.4.3 (commonName) -> 06 03 55 04 03
def oidCommonName : ByteArray :=
  derTlv 0x06 (ByteArray.mk #[0x55, 0x04, 0x03])

def derNameCN (cn : String) : ByteArray :=
  let atv := derSeq [oidCommonName, derTlv 0x0c cn.toUTF8]
  derSeq [derSet [atv]]

def derValidity : ByteArray :=
  -- 2024-01-01 00:00:00Z to 2049-12-31 23:59:59Z
  let notBefore := derTlv 0x17 "240101000000Z".toUTF8
  let notAfter := derTlv 0x17 "491231235959Z".toUTF8
  derSeq [notBefore, notAfter]

def buildSelfSignedEd25519Cert (seed : ByteArray) (cn : String := "localhost") : ByteArray :=
  let pub := ed25519PublicKey seed
  -- version [0] EXPLICIT INTEGER 2 (v3)
  let versionV3 := derTlv 0xa0 (derIntPos (ByteArray.mk #[0x02]))
  let serial := derIntPos (ByteArray.mk #[0x01])
  let issuer := derNameCN cn
  let subject := derNameCN cn
  let spki := derSeq [algIdEd25519, derBitString pub]
  let tbs := derSeq [versionV3, serial, algIdEd25519, issuer, derValidity, subject, spki]
  let sig := ed25519Sign seed tbs
  derSeq [tbs, algIdEd25519, derBitString sig]

def decodeDerTlv (b : ByteArray) : Option (UInt8 × ByteArray × ByteArray) :=
  if b.size < 2 then none
  else
    let tag := b.get! 0
    let l0 := (b.get! 1).toNat
    if l0 < 128 then
      if 2 + l0 ≤ b.size then
        some (tag, ByteArray.mk (b.data.extract 2 (2 + l0)), ByteArray.mk (b.data.extract (2 + l0) b.size))
      else none
    else if l0 == 0x81 && b.size ≥ 3 then
      let len := (b.get! 2).toNat
      if 3 + len ≤ b.size then
        some (tag, ByteArray.mk (b.data.extract 3 (3 + len)), ByteArray.mk (b.data.extract (3 + len) b.size))
      else none
    else if l0 == 0x82 && b.size ≥ 4 then
      let len := (b.get! 2).toNat * 256 + (b.get! 3).toNat
      if 4 + len ≤ b.size then
        some (tag, ByteArray.mk (b.data.extract 4 (4 + len)), ByteArray.mk (b.data.extract (4 + len) b.size))
      else none
    else none

theorem derTlv_nonempty (tag : UInt8) (content : ByteArray) :
    (derTlv tag content).size ≥ 2 + content.size := by
  unfold derTlv encodeDerLen
  split
  · simp only [ByteArray.size, Array.size_append]; change 1 + 1 + content.data.size ≥ 2 + content.data.size; omega
  · split
    · simp only [ByteArray.size, Array.size_append]; change 1 + 2 + content.data.size ≥ 2 + content.data.size; omega
    · simp only [ByteArray.size, Array.size_append]; change 1 + 3 + content.data.size ≥ 2 + content.data.size; omega

end Server.Crypto.X509Der
