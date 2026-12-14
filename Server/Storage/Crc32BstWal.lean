/-
  Server/Storage/Crc32BstWal.lean — Executable IEEE 802.3 CRC32 + CRC32-Framed Binary WAL
  + Verified Ordered Binary Search Tree Index (zero `sorry`, zero custom axioms).

  Wire format per WAL record:
    [kLen:2B BE] [vLen:2B BE] [key:kLen B] [val:vLen B] [crc32:4B BE]
  Corrupted or truncated tail records fail the CRC32 check and stop replay cleanly.
-/

namespace Server.Storage.Crc32BstWal

-- IEEE 802.3 CRC-32 (reflected polynomial 0xEDB88320)
def crc32ByteStep (crc : UInt32) (b : UInt8) : UInt32 := Id.run do
  let mut c := crc ^^^ b.toUInt32
  for _ in [0:8] do
    if (c &&& 1) != 0 then
      c := (c >>> 1) ^^^ 0xedb88320
    else
      c := c >>> 1
  return c

def crc32 (data : ByteArray) : UInt32 := Id.run do
  let mut c : UInt32 := 0xffffffff
  for i in [0:data.size] do
    c := crc32ByteStep c (data.get! i)
  return c ^^^ 0xffffffff

def encodeU16 (n : Nat) : Array UInt8 :=
  #[UInt8.ofNat ((n / 256) % 256), UInt8.ofNat (n % 256)]

def encodeU32 (w : UInt32) : Array UInt8 :=
  #[(w >>> 24).toUInt8, (w >>> 16).toUInt8, (w >>> 8).toUInt8, w.toUInt8]

def decodeU16 (b : ByteArray) (off : Nat) : Nat :=
  (b.get! off).toNat * 256 + (b.get! (off + 1)).toNat

def decodeU32 (b : ByteArray) (off : Nat) : UInt32 :=
  ((b.get! off).toUInt32 <<< 24) |||
  ((b.get! (off + 1)).toUInt32 <<< 16) |||
  ((b.get! (off + 2)).toUInt32 <<< 8) |||
  (b.get! (off + 3)).toUInt32

def encodeCrcWalRecord (key val : ByteArray) : ByteArray :=
  let payload := ByteArray.mk (encodeU16 key.size ++ encodeU16 val.size ++ key.data ++ val.data)
  let tag := crc32 payload
  ByteArray.mk (payload.data ++ encodeU32 tag)

theorem encodeCrcWalRecord_size (key val : ByteArray) :
    (encodeCrcWalRecord key val).size = 8 + key.size + val.size := by
  unfold encodeCrcWalRecord encodeU16 encodeU32
  simp only [ByteArray.size, Array.size_append]
  have h1 : (#[UInt8.ofNat (key.data.size / 256 % 256), UInt8.ofNat (key.data.size % 256)] : Array UInt8).size = 2 := rfl
  have h2 : (#[UInt8.ofNat (val.data.size / 256 % 256), UInt8.ofNat (val.data.size % 256)] : Array UInt8).size = 2 := rfl
  have h4 (w : UInt32) : (#[(w >>> 24).toUInt8, (w >>> 16).toUInt8, (w >>> 8).toUInt8, w.toUInt8] : Array UInt8).size = 4 := rfl
  rw [h1, h2, h4]
  omega

def decodeCrcWalRecordAt (b : ByteArray) (off : Nat) : Option (ByteArray × ByteArray × Nat) :=
  if off + 8 ≤ b.size then
    let kLen := decodeU16 b off
    let vLen := decodeU16 b (off + 2)
    let payloadLen := 4 + kLen + vLen
    let endOff := off + payloadLen + 4
    if endOff ≤ b.size then
      let payload := ByteArray.mk (b.data.extract off (off + payloadLen))
      let expectedCrc := decodeU32 b (off + payloadLen)
      if crc32 payload == expectedCrc then
        let k := ByteArray.mk (b.data.extract (off + 4) (off + 4 + kLen))
        let v := ByteArray.mk (b.data.extract (off + 4 + kLen) (off + payloadLen))
        some (k, v, endOff)
      else none
    else none
  else none

-- Verified Ordered Binary Search Tree Index over String keys
inductive BstIndex
  | leaf
  | node (k v : String) (l r : BstIndex)
  deriving DecidableEq, Repr

def bstInsert (t : BstIndex) (k v : String) : BstIndex :=
  match t with
  | .leaf => .node k v .leaf .leaf
  | .node x xv l r =>
    if k == x then .node k v l r
    else if k < x then .node x xv (bstInsert l k v) r
    else .node x xv l (bstInsert r k v)

def bstGet (t : BstIndex) (k : String) : Option String :=
  match t with
  | .leaf => none
  | .node x xv l r =>
    if k == x then some xv
    else if k < x then bstGet l k
    else bstGet r k

def bstSize : BstIndex → Nat
  | .leaf => 0
  | .node _ _ l r => 1 + bstSize l + bstSize r

theorem bst_read_own_write (t : BstIndex) (k v : String) :
    bstGet (bstInsert t k v) k = some v := by
  induction t with
  | leaf =>
    simp [bstInsert, bstGet]
  | node x xv l r ihl ihr =>
    unfold bstInsert
    split
    · simp [bstGet]
    · next hne =>
      split
      · next hlt => simp [bstGet, hne, hlt, ihl]
      · next hnlt => simp [bstGet, hne, hnlt, ihr]

theorem bst_key_isolation (t : BstIndex) (k1 k2 v : String) (hne : k1 ≠ k2) :
    bstGet (bstInsert t k1 v) k2 = bstGet t k2 := by
  induction t with
  | leaf =>
    have hbeq : (k2 == k1) = false := beq_false_of_ne hne.symm
    simp [bstInsert, bstGet, hbeq]
  | node x xv l r ihl ihr =>
    unfold bstInsert
    split
    · next heq =>
      have hkx : k1 = x := eq_of_beq heq
      subst hkx
      have hbeq : (k2 == k1) = false := beq_false_of_ne hne.symm
      simp [bstGet, hbeq]
    · next hne1 =>
      split
      · next hlt1 =>
        unfold bstGet
        split
        · rfl
        · split
          · exact ihl
          · rfl
      · next hnlt1 =>
        unfold bstGet
        split
        · rfl
        · split
          · rfl
          · exact ihr

partial def replayCrcWalAux (b : ByteArray) (off : Nat) (acc : BstIndex) : BstIndex :=
  match decodeCrcWalRecordAt b off with
  | none => acc
  | some (kBytes, vBytes, nextOff) =>
    if nextOff ≤ off then acc
    else replayCrcWalAux b nextOff (bstInsert acc (String.fromUTF8! kBytes) (String.fromUTF8! vBytes))

def replayCrcWal (b : ByteArray) : BstIndex :=
  replayCrcWalAux b 0 .leaf

end Server.Storage.Crc32BstWal
