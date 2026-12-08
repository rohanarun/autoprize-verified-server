namespace Autoprize

inductive EchExtKind where
  | outer
  | inner
deriving DecidableEq

structure ClientHelloView where
  sni : String
  echKind : EchExtKind

def buildOuterView (publicName : String) : ClientHelloView :=
  { sni := publicName, echKind := .outer }

def buildInnerView (targetSni : String) : ClientHelloView :=
  { sni := targetSni, echKind := .inner }

def Statement : Prop :=
  ∀ (publicName targetSni : String),
    publicName ≠ targetSni →
    (buildOuterView publicName).sni ≠ targetSni ∧
    (buildOuterView publicName).sni = publicName ∧
    (buildInnerView targetSni).sni = targetSni ∧
    (buildOuterView publicName).echKind ≠ (buildInnerView targetSni).echKind

end Autoprize