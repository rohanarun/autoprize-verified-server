namespace Autoprize

structure CookieHandshake where
  hrrCookie : List UInt8
  ch2Cookie : Option (List UInt8)
  accepted : Bool

def verifyCh2Cookie (hrrCookie : List UInt8) (ch2Cookie : Option (List UInt8)) : Bool :=
  match ch2Cookie with
  | none => false
  | some c => !hrrCookie.isEmpty && (c == hrrCookie)

def Statement : Prop :=
  ∀ (hrrC : List UInt8) (ch2C : Option (List UInt8)),
    verifyCh2Cookie hrrC ch2C = true →
    ch2C = some hrrC ∧ hrrC.length > 0

end Autoprize