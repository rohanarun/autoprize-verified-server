namespace Autoprize

/-! HTTP/1.1 chunked transfer encoding (RFC 9112 §7.1) over a body of characters, without extensions or trailers. -/

def crlf : List Char := ['\r', '\n']

/-- Lower-case hexadecimal, no leading zeros ("0" for zero). -/
def toHex (n : Nat) : List Char := Nat.toDigits 16 n

def hexVal? (c : Char) : Option Nat :=
  if '0' ≤ c ∧ c ≤ '9' then some (c.toNat - '0'.toNat)
  else if 'a' ≤ c ∧ c ≤ 'f' then some (c.toNat - 'a'.toNat + 10)
  else if 'A' ≤ c ∧ c ≤ 'F' then some (c.toNat - 'A'.toNat + 10)
  else none

/-- Parse a non-empty run of hex digits. -/
def ofHex? (cs : List Char) : Option Nat :=
  if cs = [] then none else cs.foldlM (fun acc c => (hexVal? c).map (acc * 16 + ·)) 0

/-- One chunk: size in hex, CRLF, the data, CRLF. -/
def encodeChunk (data : List Char) : List Char := toHex data.length ++ crlf ++ data ++ crlf

/-- The sender: empty chunks are skipped (a zero-size chunk would end the body), then the last-chunk "0" CRLF CRLF. -/
def encode (chunks : List (List Char)) : List Char :=
  (chunks.filter (· ≠ [])).flatMap encodeChunk ++ ['0'] ++ crlf ++ crlf

/-- The receiver.  `fuel` bounds the number of chunks; `decode` gives it more than enough. -/
def decodeAux : Nat → List Char → List Char → Option (List Char)
  | 0, _, _ => none
  | fuel + 1, input, body =>
    let sizeDigits := input.takeWhile (· ≠ '\r')
    let rest := input.dropWhile (· ≠ '\r')
    match ofHex? sizeDigits, rest with
    | some 0, '\r' :: '\n' :: '\r' :: '\n' :: [] => some body
    | some (n + 1), '\r' :: '\n' :: more =>
      if more.length < n + 1 then none
      else match more.drop (n + 1) with
        | '\r' :: '\n' :: next => decodeAux fuel next (body ++ more.take (n + 1))
        | _ => none
    | _, _ => none

def decode (input : List Char) : Option (List Char) := decodeAux (input.length + 1) input []

/-- Round trip: whatever the sender encodes, the receiver decodes to the concatenated body. -/
def Statement : Prop := ∀ chunks : List (List Char), decode (encode chunks) = some chunks.flatten

end Autoprize
