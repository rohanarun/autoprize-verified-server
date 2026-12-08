namespace Autoprize

def semi : UInt8 := 59
def cr   : UInt8 := 13
def lf   : UInt8 := 10

def safeCookieVal (bs : List UInt8) : Bool :=
  !bs.isEmpty && bs.all (fun b => b != semi && b != cr && b != lf && b != 0)

structure Cookie where
  val      : List UInt8
  httpOnly : Bool
  secure   : Bool
  sameSite : Bool   -- true = Lax/Strict
  deriving DecidableEq

def buildSessionCookie (val : List UInt8) : Option Cookie :=
  if safeCookieVal val then
    some { val := val, httpOnly := true, secure := true, sameSite := true }
  else none

def Statement : Prop :=
  ∀ (val : List UInt8),
    (∀ c, buildSessionCookie val = some c ->
      c.httpOnly = true ∧ c.secure = true ∧ c.sameSite = true ∧
      semi ∉ c.val ∧ cr ∉ c.val ∧ lf ∉ c.val) ∧
    ((semi ∈ val ∨ cr ∈ val ∨ lf ∈ val) -> buildSessionCookie val = none)

end Autoprize
