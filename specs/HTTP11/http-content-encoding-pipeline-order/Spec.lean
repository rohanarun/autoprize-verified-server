namespace Autoprize

structure Codec where
  enc : List Nat -> List Nat
  dec : List Nat -> List Nat

def encodePipeline : List Codec -> List Nat -> List Nat
  | [], body => body
  | c :: cs, body => encodePipeline cs (c.enc body)

def decodePipeline : List Codec -> List Nat -> List Nat
  | [], body => body
  | c :: cs, body => decodePipeline cs (c.dec body)

def Statement : Prop :=
  ∀ (cs : List Codec),
    (∀ c ∈ cs, ∀ bs, c.dec (c.enc bs) = bs) ->
    ∀ body, decodePipeline cs.reverse (encodePipeline cs body) = body

end Autoprize
