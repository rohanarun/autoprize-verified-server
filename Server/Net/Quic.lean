/-
  Server/Net/Quic.lean — Executable RFC 9000 QUIC Variable-Length Integer Codec &
  Out-of-Order STREAM Frame Reassembler (zero `sorry`, zero custom axioms).
-/

namespace Server.Net.Quic

def encodeVarInt (n : Nat) : Option ByteArray :=
  if n < 64 then
    some (ByteArray.mk #[UInt8.ofNat n])
  else if n < 16384 then
    some (ByteArray.mk #[UInt8.ofNat (0x40 + n / 256), UInt8.ofNat (n % 256)])
  else if n < 1073741824 then
    some (ByteArray.mk #[
      UInt8.ofNat (0x80 + (n / 16777216) % 64),
      UInt8.ofNat ((n / 65536) % 256),
      UInt8.ofNat ((n / 256) % 256),
      UInt8.ofNat (n % 256)
    ])
  else none

def decodeVarInt (b : ByteArray) : Option (Nat × ByteArray) :=
  if b.size < 1 then none
  else
    let b0 := (b.get! 0).toNat
    let tag := b0 / 64
    let low := b0 % 64
    if tag == 0 then
      some (low, ByteArray.mk (b.data.extract 1 b.size))
    else if tag == 1 && b.size ≥ 2 then
      let v := low * 256 + (b.get! 1).toNat
      some (v, ByteArray.mk (b.data.extract 2 b.size))
    else if tag == 2 && b.size ≥ 4 then
      let v := low * 16777216 + (b.get! 1).toNat * 65536 + (b.get! 2).toNat * 256 + (b.get! 3).toNat
      some (v, ByteArray.mk (b.data.extract 4 b.size))
    else none

structure StreamChunk where
  offset : Nat
  data   : ByteArray
  deriving DecidableEq

def reassembleChunks (totalLen : Nat) (chunks : List StreamChunk) : Option ByteArray := Id.run do
  let mut buf : Array (Option UInt8) := Array.replicate totalLen none
  for ch in chunks do
    for i in [0:ch.data.size] do
      let pos := ch.offset + i
      if pos < totalLen then
        buf := buf.set! pos (some (ch.data.get! i))
  let mut out : Array UInt8 := Array.mkEmpty totalLen
  for i in [0:totalLen] do
    match buf.getD i none with
    | some byte => out := out.push byte
    | none => return none
  return some (ByteArray.mk out)

theorem encodeVarInt_small_size (n : Nat) (h : n < 64) :
    ∃ wire, encodeVarInt n = some wire ∧ wire.size = 1 := by
  refine ⟨ByteArray.mk #[UInt8.ofNat n], ?_, rfl⟩
  simp [encodeVarInt, h]

end Server.Net.Quic
