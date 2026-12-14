/-
  Server/Http/Streaming.lean — RFC 9112 Chunked Transfer-Encoding Decoder &
  CRLF-Injection-Free Header Sanitizer (zero `sorry`, zero custom axioms).
-/

namespace Server.Http.Streaming

def sanitizeHeaderValue (s : String) : String :=
  String.ofList (s.toList.filter (fun c => c != '\r' && c != '\n'))

theorem sanitizeHeaderValue_no_crlf (s : String) :
    '\r' ∉ (sanitizeHeaderValue s).toList ∧ '\n' ∉ (sanitizeHeaderValue s).toList := by
  simp [sanitizeHeaderValue]

def hexDigitVal (c : Char) : Option Nat :=
  if '0' ≤ c && c ≤ '9' then some (c.toNat - '0'.toNat)
  else if 'a' ≤ c && c ≤ 'f' then some (10 + c.toNat - 'a'.toNat)
  else if 'A' ≤ c && c ≤ 'F' then some (10 + c.toNat - 'A'.toNat)
  else none

def parseHexNat (s : String) : Option Nat :=
  let cs := s.trimAscii.toString.toList
  if cs.isEmpty then none
  else cs.foldlM (fun acc c => (hexDigitVal c).map (fun d => acc * 16 + d)) 0

partial def decodeChunkedAux (s : String) (acc : String) : Option String :=
  match s.splitOn "\r\n" with
  | [] => none
  | sizeLine :: rest =>
    match parseHexNat sizeLine with
    | none => none
    | some 0 => some acc
    | some n =>
      let afterSize := String.intercalate "\r\n" rest
      if afterSize.length < n + 2 then none
      else
        let chunk := (afterSize.take n).toString
        let tail := (afterSize.drop n).toString
        if tail.startsWith "\r\n" then
          decodeChunkedAux ((tail.drop 2).toString) (acc ++ chunk)
        else none

def decodeChunked (body : String) : Option String :=
  decodeChunkedAux body ""

end Server.Http.Streaming
