namespace Autoprize

structure RawHttpReq where
  hasCL    : Bool
  hasTE    : Bool
  clVal    : Nat
  teLen    : Nat
  bodyHash : Nat

structure BackendReq where
  exactLen : Nat
  bodyHash : Nat

def proxyWafForward (wafClean : Nat -> Bool) (r : RawHttpReq) : Option BackendReq :=
  if r.hasCL && r.hasTE then
    none
  else if !wafClean r.bodyHash then
    none
  else
    let len := if r.hasCL then r.clVal else r.teLen
    some { exactLen := len, bodyHash := r.bodyHash }

def Statement : Prop :=
  ∀ (wafClean : Nat -> Bool) (r : RawHttpReq) (b : BackendReq),
    proxyWafForward wafClean r = some b ->
    !(r.hasCL && r.hasTE) = true ∧
    wafClean b.bodyHash = true ∧
    b.bodyHash = r.bodyHash ∧
    b.exactLen = (if r.hasCL then r.clVal else r.teLen)

end Autoprize
