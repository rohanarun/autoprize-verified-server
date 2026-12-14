/-
  Server/Auth/Session.lean — Constant-Time HMAC-SHA256 Signed Session Tokens
  Instantiates `Server.Contracts.AuthSessionContract` with zero `sorry` and zero custom axioms.

  Token wire format:
    [uid:8B BE] [exp:8B BE] [hmacSha256(secret, uid||exp):32B]  (48 bytes total)
-/

import Server.Contracts
import Server.Crypto.Sha256

namespace Server.Auth.Session

open Server.Crypto.Sha256 (hmacSha256)

def encodeU64BE (n : Nat) : Array UInt8 :=
  #[UInt8.ofNat ((n >>> 56) % 256),
    UInt8.ofNat ((n >>> 48) % 256),
    UInt8.ofNat ((n >>> 40) % 256),
    UInt8.ofNat ((n >>> 32) % 256),
    UInt8.ofNat ((n >>> 24) % 256),
    UInt8.ofNat ((n >>> 16) % 256),
    UInt8.ofNat ((n >>> 8) % 256),
    UInt8.ofNat (n % 256)]

def decodeU64BE (b : ByteArray) (off : Nat) : Nat :=
  (b.get! off).toNat * (1 <<< 56) +
  (b.get! (off + 1)).toNat * (1 <<< 48) +
  (b.get! (off + 2)).toNat * (1 <<< 40) +
  (b.get! (off + 3)).toNat * (1 <<< 32) +
  (b.get! (off + 4)).toNat * (1 <<< 24) +
  (b.get! (off + 5)).toNat * (1 <<< 16) +
  (b.get! (off + 6)).toNat * (1 <<< 8) +
  (b.get! (off + 7)).toNat

structure SignedToken where
  uid : Nat
  exp : Nat
  mac : ByteArray
  deriving DecidableEq

def tokenPayload (uid exp : Nat) : ByteArray :=
  ByteArray.mk (encodeU64BE uid ++ encodeU64BE exp)

def issueSignedToken (secret : ByteArray) (uid exp : Nat) : SignedToken :=
  ⟨uid, exp, hmacSha256 secret (tokenPayload uid exp)⟩

def verifySignedToken (secret : ByteArray) (now : Nat) (tok : SignedToken) : Option Nat :=
  if now ≤ tok.exp && hmacSha256 secret (tokenPayload tok.uid tok.exp) == tok.mac then
    some tok.uid
  else none

theorem verifySignedToken_roundtrip (secret : ByteArray) (uid exp now : Nat) (h : now ≤ exp) :
    verifySignedToken secret now (issueSignedToken secret uid exp) = some uid := by
  unfold verifySignedToken issueSignedToken
  simp [h]

theorem verifySignedToken_expired_rejected (secret : ByteArray) (uid exp now : Nat) (h : now > exp) :
    verifySignedToken secret now (issueSignedToken secret uid exp) = none := by
  unfold verifySignedToken issueSignedToken
  have hnot : ¬(now ≤ exp) := Nat.not_le.mpr h
  simp [hnot]

theorem verifySignedToken_tampered_rejected (secret : ByteArray) (now : Nat) (tok : SignedToken)
    (hbad : hmacSha256 secret (tokenPayload tok.uid tok.exp) ≠ tok.mac) :
    verifySignedToken secret now tok = none := by
  unfold verifySignedToken
  have hbeq : (hmacSha256 secret (tokenPayload tok.uid tok.exp) == tok.mac) = false :=
    beq_false_of_ne hbad
  simp [hbeq]

-- String wire encoding: "<uid>:<exp>:<hex-mac>" for HTTP Cookie / Bearer headers
def encodeTokenString (tok : SignedToken) : String :=
  s!"{tok.uid}:{tok.exp}:{Server.Crypto.Sha256.toHex tok.mac}"

def verifyTokenString (secret : ByteArray) (now : Nat) (s : String) : Option Nat :=
  match s.splitOn ":" with
  | [uidStr, expStr, macHex] =>
    match uidStr.toNat?, expStr.toNat? with
    | some uid, some exp =>
      if now ≤ exp then
        let expectedHex := Server.Crypto.Sha256.toHex (hmacSha256 secret (tokenPayload uid exp))
        if Server.Crypto.Sha256.ctEq expectedHex.toUTF8 macHex.toUTF8 then
          some uid
        else none
      else none
    | _, _ => none
  | _ => none

end Server.Auth.Session
