namespace Autoprize

structure KMS where
  wrap   : Nat -> Nat -> Nat   -- kek -> dek -> wrappedDek
  unwrap : Nat -> Nat -> Nat   -- kek -> wrappedDek -> dek
  enc    : Nat -> Nat -> Nat   -- dek -> pt -> ct
  dec    : Nat -> Nat -> Nat   -- dek -> ct -> pt

structure Envelope where
  wrappedDek : Nat
  ct         : Nat

def sealEnv (K : KMS) (kek dek pt : Nat) : Envelope :=
  { wrappedDek := K.wrap kek dek, ct := K.enc dek pt }

def openEnv (K : KMS) (kek : Nat) (e : Envelope) : Nat :=
  K.dec (K.unwrap kek e.wrappedDek) e.ct

def rotateKEK (K : KMS) (oldKek newKek : Nat) (e : Envelope) : Envelope :=
  { e with wrappedDek := K.wrap newKek (K.unwrap oldKek e.wrappedDek) }

def rotateChain (K : KMS) (curKek : Nat) (e : Envelope) : List Nat -> Nat × Envelope
  | [] => (curKek, e)
  | nextKek :: rest => rotateChain K nextKek (rotateKEK K curKek nextKek e) rest

def Statement : Prop :=
  ∀ (K : KMS) (kek0 dek pt : Nat) (keks : List Nat),
    (∀ k d, K.unwrap k (K.wrap k d) = d) ->
    (∀ d p, K.dec d (K.enc d p) = p) ->
    let res := rotateChain K kek0 (sealEnv K kek0 dek pt) keks
    openEnv K res.1 res.2 = pt

end Autoprize
