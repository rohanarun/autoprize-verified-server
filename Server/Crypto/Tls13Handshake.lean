/-
  Server/Crypto/Tls13Handshake.lean — Real RFC 8446 TLS 1.3 Server Handshake
  Cipher suite: TLS_CHACHA20_POLY1305_SHA256 (0x1303)
  Key exchange: X25519 (0x001d)
  Signature:    Ed25519 (0x0807) with self-signed X.509 v3 DER certificate

  Zero `sorry`, zero `native_decide`, zero custom axioms.
-/

import Server.Crypto.Sha256
import Server.Crypto.X25519
import Server.Crypto.Ed25519
import Server.Crypto.X509Der
import Server.Crypto.Tls13

namespace Server.Crypto.Tls13Handshake

open Server.Crypto.Sha256 (sha256 hmacSha256 hkdfExtract)
open Server.Crypto.X25519 (x25519)
open Server.Crypto.Ed25519 (ed25519Sign)
open Server.Crypto.X509Der (buildSelfSignedEd25519Cert)
open Server.Crypto.Tls13 (tls13ExpandLabel deriveSecret encryptTls13Record decryptTls13Record)

def u16BE (n : Nat) : Array UInt8 :=
  #[UInt8.ofNat ((n / 256) % 256), UInt8.ofNat (n % 256)]

def u24BE (n : Nat) : Array UInt8 :=
  #[UInt8.ofNat ((n / 65536) % 256), UInt8.ofNat ((n / 256) % 256), UInt8.ofNat (n % 256)]

def readU16BE (b : ByteArray) (off : Nat) : Nat :=
  (b.get! off).toNat * 256 + (b.get! (off + 1)).toNat

def wrapHandshakeMsg (htype : UInt8) (body : ByteArray) : ByteArray :=
  ByteArray.mk (#[htype] ++ u24BE body.size ++ body.data)

def wrapPlainRecord (ctype : UInt8) (payload : ByteArray) : ByteArray :=
  ByteArray.mk (#[ctype, 0x03, 0x03] ++ u16BE payload.size ++ payload.data)

structure ParsedClientHello where
  sessionId : ByteArray
  clientX25519Pub : ByteArray

-- Parse X25519 (group 0x001d) key_share from TLS 1.3 ClientHello handshake message (starting at 0x01)
def findX25519KeyShare (exts : ByteArray) : Option ByteArray := Id.run do
  let mut off : Nat := 0
  while off + 4 ≤ exts.size do
    let extType := readU16BE exts off
    let extLen := readU16BE exts (off + 2)
    let bodyOff := off + 4
    if bodyOff + extLen > exts.size then
      return none
    if extType == 0x0033 && extLen ≥ 2 then
      let listLen := readU16BE exts bodyOff
      let mut pos := bodyOff + 2
      let limit := min (bodyOff + 2 + listLen) (bodyOff + extLen)
      while pos + 4 ≤ limit do
        let grp := readU16BE exts pos
        let klen := readU16BE exts (pos + 2)
        if grp == 0x001d && klen == 32 && pos + 4 + 32 ≤ limit then
          return some (ByteArray.mk (exts.data.extract (pos + 4) (pos + 4 + 32)))
        pos := pos + 4 + klen
    off := bodyOff + extLen
  return none

def parseClientHello (hsMsg : ByteArray) : Option ParsedClientHello :=
  if hsMsg.size < 4 + 34 + 1 then none
  else if hsMsg.get! 0 != 0x01 then none
  else
    let sidOff := 4 + 34
    let sidLen := (hsMsg.get! sidOff).toNat
    let csOff := sidOff + 1 + sidLen
    if csOff + 2 > hsMsg.size then none
    else
      let sid := ByteArray.mk (hsMsg.data.extract (sidOff + 1) csOff)
      let csLen := readU16BE hsMsg csOff
      let compOff := csOff + 2 + csLen
      if compOff + 1 > hsMsg.size then none
      else
        let compLen := (hsMsg.get! compOff).toNat
        let extOff := compOff + 1 + compLen
        if extOff + 2 > hsMsg.size then none
        else
          let extLen := readU16BE hsMsg extOff
          if extOff + 2 + extLen > hsMsg.size then none
          else
            let exts := ByteArray.mk (hsMsg.data.extract (extOff + 2) (extOff + 2 + extLen))
            match findX25519KeyShare exts with
            | some pub => some ⟨sid, pub⟩
            | none => none

structure Tls13TrafficKeys where
  cHsKey : ByteArray
  cHsIv  : ByteArray
  cApKey : ByteArray
  cApIv  : ByteArray
  sApKey : ByteArray
  sApIv  : ByteArray

def x25519Basepoint : ByteArray :=
  ByteArray.mk (#[0x09] ++ Array.replicate 31 (0 : UInt8))

def serverHandshakeFlight (srvEphemeralSeed certSeed clientHelloMsg : ByteArray) :
    Option (ByteArray × Tls13TrafficKeys) :=
  match parseClientHello clientHelloMsg with
  | none => none
  | some ch =>
    let srvPub := x25519 srvEphemeralSeed x25519Basepoint
    let shared := x25519 srvEphemeralSeed ch.clientX25519Pub
    let srvRandom := sha256 (ByteArray.mk (srvEphemeralSeed.data ++ ch.clientX25519Pub.data))
    -- Build ServerHello (TLS 1.3, TLS_CHACHA20_POLY1305_SHA256 = 0x1303)
    let extSupportedVer : Array UInt8 := #[0x00, 0x2b, 0x00, 0x02, 0x03, 0x04]
    let extKeyShare : Array UInt8 := #[0x00, 0x33, 0x00, 0x24, 0x00, 0x1d, 0x00, 0x20] ++ srvPub.data
    let shExts := extSupportedVer ++ extKeyShare
    let shBody := ByteArray.mk (
      #[0x03, 0x03] ++ srvRandom.data ++
      #[UInt8.ofNat ch.sessionId.size] ++ ch.sessionId.data ++
      #[0x13, 0x03, 0x00] ++
      u16BE shExts.size ++ shExts
    )
    let shMsg := wrapHandshakeMsg 0x02 shBody

    -- RFC 8446 §7.1 Key Schedule
    let zero32 := ByteArray.mk (Array.replicate 32 (0 : UInt8))
    let earlySecret := hkdfExtract zero32 zero32
    let emptyHash := sha256 ByteArray.empty
    let derived1 := deriveSecret earlySecret "derived" emptyHash
    let hsSecret := hkdfExtract derived1 shared

    let th1 := sha256 (ByteArray.mk (clientHelloMsg.data ++ shMsg.data))
    let cHsTraffic := deriveSecret hsSecret "c hs traffic" th1
    let sHsTraffic := deriveSecret hsSecret "s hs traffic" th1
    let cHsKey := tls13ExpandLabel cHsTraffic "key" ByteArray.empty 32
    let cHsIv  := tls13ExpandLabel cHsTraffic "iv"  ByteArray.empty 12
    let sHsKey := tls13ExpandLabel sHsTraffic "key" ByteArray.empty 32
    let sHsIv  := tls13ExpandLabel sHsTraffic "iv"  ByteArray.empty 12

    -- EncryptedExtensions (empty)
    let eeMsg := wrapHandshakeMsg 0x08 (ByteArray.mk #[0x00, 0x00])

    -- Certificate (Ed25519 self-signed X.509 v3 DER)
    let certDer := buildSelfSignedEd25519Cert certSeed "localhost"
    let certEntry := u24BE certDer.size ++ certDer.data ++ #[0x00, 0x00]
    let certMsg := wrapHandshakeMsg 0x0b (ByteArray.mk (#[0x00] ++ u24BE certEntry.size ++ certEntry))

    -- CertificateVerify (ed25519 = 0x0807)
    let th2 := sha256 (ByteArray.mk (clientHelloMsg.data ++ shMsg.data ++ eeMsg.data ++ certMsg.data))
    let cvPrefix := Array.replicate 64 (0x20 : UInt8) ++ "TLS 1.3, server CertificateVerify".toUTF8.data ++ #[0x00]
    let cvSig := ed25519Sign certSeed (ByteArray.mk (cvPrefix ++ th2.data))
    let cvMsg := wrapHandshakeMsg 0x0f (ByteArray.mk (#[0x08, 0x07, 0x00, 0x40] ++ cvSig.data))

    -- Server Finished
    let th3 := sha256 (ByteArray.mk (clientHelloMsg.data ++ shMsg.data ++ eeMsg.data ++ certMsg.data ++ cvMsg.data))
    let sFinKey := tls13ExpandLabel sHsTraffic "finished" ByteArray.empty 32
    let sFinMac := hmacSha256 sFinKey th3
    let finMsg := wrapHandshakeMsg 0x14 sFinMac

    -- Application Traffic Secrets
    let th4 := sha256 (ByteArray.mk (clientHelloMsg.data ++ shMsg.data ++ eeMsg.data ++ certMsg.data ++ cvMsg.data ++ finMsg.data))
    let derived2 := deriveSecret hsSecret "derived" emptyHash
    let masterSecret := hkdfExtract derived2 zero32
    let cApTraffic := deriveSecret masterSecret "c ap traffic" th4
    let sApTraffic := deriveSecret masterSecret "s ap traffic" th4
    let cApKey := tls13ExpandLabel cApTraffic "key" ByteArray.empty 32
    let cApIv  := tls13ExpandLabel cApTraffic "iv"  ByteArray.empty 12
    let sApKey := tls13ExpandLabel sApTraffic "key" ByteArray.empty 32
    let sApIv  := tls13ExpandLabel sApTraffic "iv"  ByteArray.empty 12

    -- Wire flight: ServerHello (plaintext) || CCS (compat) || Encrypted(EE || Cert || CV || Fin)
    let encFlightPlain := ByteArray.mk (eeMsg.data ++ certMsg.data ++ cvMsg.data ++ finMsg.data)
    match encryptTls13Record sHsKey sHsIv 0 0x16 encFlightPlain with
    | none => none
    | some encRec =>
      let shRec := wrapPlainRecord 0x16 shMsg
      let ccsRec := ByteArray.mk #[0x14, 0x03, 0x03, 0x00, 0x01, 0x01]
      let outWire := ByteArray.mk (shRec.data ++ ccsRec.data ++ encRec.data)
      some (outWire, ⟨cHsKey, cHsIv, cApKey, cApIv, sApKey, sApIv⟩)

theorem wrapHandshakeMsg_header (htype : UInt8) (body : ByteArray) :
    (wrapHandshakeMsg htype body).size = 4 + body.size := by
  unfold wrapHandshakeMsg u24BE
  simp only [ByteArray.size, Array.size_append]
  change 1 + 3 + body.data.size = 4 + body.data.size
  omega

end Server.Crypto.Tls13Handshake
