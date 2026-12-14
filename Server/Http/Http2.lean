/-
  Server/Http/Http2.lean — Executable RFC 9113 HTTP/2 9-Byte Frame Codec &
  RFC 7541 HPACK Dynamic Table Eviction (zero `sorry`, zero custom axioms).
-/

namespace Server.Http.Http2

structure Http2Frame where
  ftype    : UInt8
  flags    : UInt8
  streamId : UInt32
  payload  : ByteArray
  deriving DecidableEq

def encodeFrame (f : Http2Frame) : ByteArray :=
  let len := f.payload.size
  let sid := f.streamId &&& 0x7fffffff
  let hdr : Array UInt8 := #[
    UInt8.ofNat ((len / 65536) % 256),
    UInt8.ofNat ((len / 256) % 256),
    UInt8.ofNat (len % 256),
    f.ftype,
    f.flags,
    ((sid >>> 24) &&& 0x7f).toUInt8,
    ((sid >>> 16) &&& 0xff).toUInt8,
    ((sid >>> 8) &&& 0xff).toUInt8,
    (sid &&& 0xff).toUInt8
  ]
  ByteArray.mk (hdr ++ f.payload.data)

def decodeFrame (wire : ByteArray) : Option (Http2Frame × ByteArray) :=
  if wire.size < 9 then none
  else
    let len := (wire.get! 0).toNat * 65536 + (wire.get! 1).toNat * 256 + (wire.get! 2).toNat
    if 9 + len ≤ wire.size then
      let ftype := wire.get! 3
      let flags := wire.get! 4
      let sid : UInt32 :=
        (((wire.get! 5) &&& 0x7f).toUInt32 <<< 24) |||
        ((wire.get! 6).toUInt32 <<< 16) |||
        ((wire.get! 7).toUInt32 <<< 8) |||
        (wire.get! 8).toUInt32
      let payload := ByteArray.mk (wire.data.extract 9 (9 + len))
      let rest := ByteArray.mk (wire.data.extract (9 + len) wire.size)
      some (⟨ftype, flags, sid, payload⟩, rest)
    else none

theorem encodeFrame_size (f : Http2Frame) :
    (encodeFrame f).size = 9 + f.payload.size := by
  unfold encodeFrame
  simp only [ByteArray.size, Array.size_append]
  rfl

-- RFC 7541 HPACK Dynamic Table with 32-byte per-entry accounting
abbrev HpackEntry := String × String

def entryBytes (e : HpackEntry) : Nat :=
  e.1.toUTF8.size + e.2.toUTF8.size + 32

def tableBytes : List HpackEntry → Nat
  | [] => 0
  | e :: es => entryBytes e + tableBytes es

def evictToFit (maxSz : Nat) : List HpackEntry → List HpackEntry
  | [] => []
  | x :: xs =>
    if tableBytes (x :: xs) ≤ maxSz then x :: xs
    else evictToFit maxSz (x :: xs).dropLast
termination_by xs => xs.length
decreasing_by simp [List.length_dropLast]

theorem evictToFit_bound (maxSz : Nat) (xs : List HpackEntry) :
    tableBytes (evictToFit maxSz xs) ≤ maxSz := by
  fun_induction evictToFit maxSz xs with
  | case1 => simp [tableBytes]
  | case2 x xs hle => exact hle
  | case3 x xs _ ih => exact ih

end Server.Http.Http2
