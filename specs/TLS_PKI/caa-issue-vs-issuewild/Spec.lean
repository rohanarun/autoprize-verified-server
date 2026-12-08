namespace Autoprize

inductive CAATag where
  | issue
  | issuewild
  | iodef
  deriving DecidableEq, Repr

structure CAARec where
  tag : CAATag
  caId : Option Nat
  deriving DecidableEq, Repr

def hasIssueWild (rrs : List CAARec) : Bool :=
  rrs.any (fun r => r.tag == CAATag.issuewild)

def caaAllows (isWildcard : Bool) (ca : Nat) (rrs : List CAARec) : Bool :=
  if isWildcard then
    if hasIssueWild rrs then
      rrs.any (fun r => r.tag == CAATag.issuewild && r.caId == some ca)
    else
      rrs.any (fun r => r.tag == CAATag.issue && r.caId == some ca)
  else
    rrs.any (fun r => r.tag == CAATag.issue && r.caId == some ca)

def Statement : Prop :=
  (∀ (a b : Nat), a ≠ b →
    caaAllows true a [{ tag := CAATag.issue, caId := some a }, { tag := CAATag.issuewild, caId := some b }] = false) ∧
  (∀ (a : Nat) (rrs : List CAARec),
    hasIssueWild rrs = false → caaAllows true a rrs = caaAllows false a rrs)

end Autoprize
