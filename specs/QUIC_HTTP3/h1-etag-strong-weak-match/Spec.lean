namespace Autoprize

structure ETag where
  weak : Bool
  opaqueTag : String
  deriving DecidableEq, Repr

def strongMatch (a b : ETag) : Bool :=
  (!a.weak) && (!b.weak) && (a.opaqueTag == b.opaqueTag)

def weakMatch (a b : ETag) : Bool :=
  a.opaqueTag == b.opaqueTag

def Statement : Prop :=
  (∀ a b : ETag, strongMatch a b = true → weakMatch a b = true) ∧
  (∀ a : ETag, weakMatch a a = true) ∧
  (∀ a b : ETag, weakMatch a b = weakMatch b a) ∧
  (∀ a b c : ETag, weakMatch a b = true → weakMatch b c = true → weakMatch a c = true) ∧
  (∀ s : String, strongMatch { weak := true, opaqueTag := s } { weak := true, opaqueTag := s } = false)

end Autoprize
