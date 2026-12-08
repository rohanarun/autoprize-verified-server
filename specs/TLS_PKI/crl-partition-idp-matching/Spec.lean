namespace Autoprize

structure IDPScope where
  onlyUser : Bool
  onlyCA : Bool
  deriving DecidableEq, Repr

def idpCovers (idp : IDPScope) (isCA : Bool) : Bool :=
  if idp.onlyUser && idp.onlyCA then false
  else if idp.onlyUser then !isCA
  else if idp.onlyCA then isCA
  else true

def Statement : Prop :=
  (∀ (idp : IDPScope), idp.onlyUser = true → idpCovers idp true = false) ∧
  (∀ (idp : IDPScope), idp.onlyCA = true → idpCovers idp false = false) ∧
  (∀ (isCA : Bool), idpCovers { onlyUser := false, onlyCA := false } isCA = true)

end Autoprize
