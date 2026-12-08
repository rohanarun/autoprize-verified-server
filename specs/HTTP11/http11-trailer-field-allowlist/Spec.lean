namespace Autoprize

def isForbiddenTrailer (k : Nat) : Bool :=
  k == 1 || k == 2 || k == 3 || k == 4 -- Host, Content-Length, Transfer-Encoding, Authorization

def mergeTrailers (base trailers : List (Nat × Nat)) : List (Nat × Nat) :=
  base ++ trailers.filter (fun kv => !isForbiddenTrailer kv.1)

def Statement : Prop :=
  (∀ base trailers kv, kv ∈ mergeTrailers base trailers -> isForbiddenTrailer kv.1 = true -> kv ∈ base) ∧
  (∀ base trailers kv, kv ∈ base -> kv ∈ mergeTrailers base trailers) ∧
  (∀ base trailers kv, kv ∈ trailers -> isForbiddenTrailer kv.1 = false -> kv ∈ mergeTrailers base trailers)

end Autoprize
