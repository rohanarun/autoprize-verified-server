namespace Autoprize

structure TaggedExt where
  extType : Nat
  sensitive : Bool
  payload : List UInt8
deriving DecidableEq

def buildOuterExts (innerExts : List TaggedExt) (publicSniExt : TaggedExt) : List TaggedExt :=
  publicSniExt :: innerExts.filter (fun e => !e.sensitive)

def Statement : Prop :=
  ∀ (innerExts : List TaggedExt) (pubSni : TaggedExt),
    pubSni.sensitive = false →
    (∀ e ∈ buildOuterExts innerExts pubSni, e.sensitive = false) ∧
    (∀ e ∈ innerExts, e.sensitive = false → e ∈ buildOuterExts innerExts pubSni)

end Autoprize