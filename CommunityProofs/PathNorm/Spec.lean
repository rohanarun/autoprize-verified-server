-- Auto-wired verbatim from specs/HTTP11/http11-uri-path-normalization-confinement/Spec.lean (sha256:c231abd6a4c07a98)
namespace Community.PathNorm

namespace Autoprize

-- Segment encoding: 0 = ".", 1 = "..", >= 2 = normal directory/file segment
def stepSeg (acc : List Nat) (seg : Nat) : List Nat :=
  if seg = 0 then acc
  else if seg = 1 then acc.tail
  else seg :: acc

def normalizePath (segs : List Nat) : List Nat :=
  (segs.foldl stepSeg []).reverse

def Statement : Prop :=
  (∀ segs, 0 ∉ normalizePath segs ∧ 1 ∉ normalizePath segs) ∧
  (∀ segs, (normalizePath segs).length ≤ segs.length) ∧
  (∀ segs, normalizePath (normalizePath segs) = normalizePath segs)

end Autoprize

end Community.PathNorm
