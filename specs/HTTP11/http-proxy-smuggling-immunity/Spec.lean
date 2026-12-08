namespace Autoprize

/-- A single HTTP/1.1 request with method, target, custom headers, and body bytes. -/
structure HttpReq where
  method  : List UInt8
  target  : List UInt8
  headers : List (List UInt8 × List UInt8)
  body    : List UInt8
  deriving DecidableEq

def cr : UInt8 := 13
def lf : UInt8 := 10
def sp : UInt8 := 32
def colon : UInt8 := 58

/-- A token/value is header-safe if it contains no CR, LF, NUL, or colon/space issues. -/
def noCRLF (bs : List UInt8) : Bool :=
  bs.all (fun b => b != cr && b != lf && b != 0)

def validToken (bs : List UInt8) : Bool :=
  !bs.isEmpty && bs.all (fun b => b != cr && b != lf && b != sp && b != colon && b != 0)

def validReq (r : HttpReq) : Bool :=
  validToken r.method &&
  validToken r.target &&
  r.headers.all (fun kv => validToken kv.1 && noCRLF kv.2)

/-- Decimal encoding of natural numbers into ASCII bytes. -/
def natToAsciiAux : Nat -> Nat -> List UInt8 -> List UInt8
  | 0, _, acc => acc
  | fuel + 1, n, acc =>
      let d : UInt8 := UInt8.ofNat (48 + n % 10)
      if n < 10 then d :: acc
      else natToAsciiAux fuel (n / 10) (d :: acc)

def natToAscii (n : Nat) : List UInt8 :=
  natToAsciiAux (n + 1) n []

def asciiToNatAux : List UInt8 -> Nat -> Option Nat
  | [], acc => some acc
  | b :: rest, acc =>
      if 48 ≤ b.toNat ∧ b.toNat ≤ 57 then
        asciiToNatAux rest (acc * 10 + (b.toNat - 48))
      else none

def asciiToNat : List UInt8 -> Option Nat
  | [] => none
  | bs => asciiToNatAux bs 0

def clName : List UInt8 :=
  [67, 111, 110, 116, 101, 110, 116, 45, 76, 101, 110, 103, 116, 104] -- "Content-Length"

def encodeHeader (kv : List UInt8 × List UInt8) : List UInt8 :=
  kv.1 ++ [colon, sp] ++ kv.2 ++ [cr, lf]

/-- Canonical proxy serializer: writes request line, explicit Content-Length, sanitized headers, CRLF, and exact body. -/
def encodeReq (r : HttpReq) : List UInt8 :=
  r.method ++ [sp] ++ r.target ++ [cr, lf] ++
  encodeHeader (clName, natToAscii r.body.length) ++
  (r.headers.flatMap encodeHeader) ++
  [cr, lf] ++
  r.body

def encodeStream (rs : List HttpReq) : List UInt8 :=
  rs.flatMap encodeReq

/-- Split a byte list at the first occurrence of CRLF. -/
def splitCRLF : List UInt8 -> Option (List UInt8 × List UInt8)
  | [] => none
  | [_] => none
  | a :: b :: rest =>
      if a == cr && b == lf then some ([], rest)
      else
        match splitCRLF (b :: rest) with
        | none => none
        | some (line, tail) => some (a :: line, tail)

def splitByte (sep : UInt8) : List UInt8 -> Option (List UInt8 × List UInt8)
  | [] => none
  | b :: rest =>
      if b == sep then some ([], rest)
      else
        match splitByte sep rest with
        | none => none
        | some (lhs, rhs) => some (b :: lhs, rhs)

def parseHeaders : Nat -> List UInt8 -> Option (List (List UInt8 × List UInt8) × List UInt8)
  | 0, _ => none
  | fuel + 1, bs =>
      match splitCRLF bs with
      | none => none
      | some ([], rest) => some ([], rest)
      | some (line, rest) =>
          match splitByte colon line with
          | none => none
          | some (k, spVal) =>
              match spVal with
              | b :: v =>
                  if b == sp then
                    match parseHeaders fuel rest with
                    | none => none
                    | some (hs, tail) => some ((k, v) :: hs, tail)
                  else none
              | [] => none

/-- Back-end origin parser for one request from a keep-alive TCP byte stream. -/
def parseOneReq (bs : List UInt8) : Option (HttpReq × List UInt8) :=
  match splitCRLF bs with
  | none => none
  | some (reqLine, rest1) =>
      match splitByte sp reqLine with
      | none => none
      | some (method, target) =>
          match parseHeaders (rest1.length + 1) rest1 with
          | none => none
          | some (allHeaders, rest2) =>
              match allHeaders with
              | (k, v) :: userHeaders =>
                  if k == clName then
                    match asciiToNat v with
                    | none => none
                    | some cl =>
                        if cl ≤ rest2.length then
                          let body := rest2.take cl
                          let rem := rest2.drop cl
                          some ({ method := method, target := target, headers := userHeaders, body := body }, rem)
                        else none
                  else none
              | [] => none

def parseStreamAux : Nat -> List UInt8 -> Option (List HttpReq)
  | _, [] => some []
  | 0, _ :: _ => none
  | fuel + 1, bs =>
      match parseOneReq bs with
      | none => none
      | some (req, rem) =>
          match parseStreamAux fuel rem with
          | none => none
          | some rs => some (req :: rs)

def parseStream (bs : List UInt8) : Option (List HttpReq) :=
  parseStreamAux (bs.length + 1) bs

/-- End-to-End Request-Smuggling Immunity: every valid pipelined request sequence
    forwarded by the proxy is parsed identically by the origin server. -/
def Statement : Prop :=
  ∀ (rs : List HttpReq),
    (∀ r ∈ rs, validReq r = true) ->
    parseStream (encodeStream rs) = some rs

end Autoprize
