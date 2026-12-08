namespace Autoprize

/-- Fixed-length hybrid X25519 + ML-KEM-768 transcript (TLS 1.3 hybrid post-quantum key exchange). -/
structure HybridTranscript where
  ssClassical : List UInt8
  ssPQ : List UInt8
  ctPQ : List UInt8
  pkPQ : List UInt8

/-- Canonical fixed-width lengths for X25519 + ML-KEM-768. -/
def WellFormed (t : HybridTranscript) : Prop :=
  t.ssClassical.length = 32 ∧
  t.ssPQ.length = 32 ∧
  t.ctPQ.length = 1088 ∧
  t.pkPQ.length = 1184

/-- Domain-separated hybrid KEM combiner input: concatenates the fixed-width classical secret,
post-quantum secret, post-quantum ciphertext, and post-quantum public key. -/
def combinerInput (t : HybridTranscript) : List UInt8 :=
  t.ssClassical ++ t.ssPQ ++ t.ctPQ ++ t.pkPQ

/-- Combine a hybrid transcript into a session key using a KDF. -/
def combine {α : Type} (kdf : List UInt8 → α) (t : HybridTranscript) : α :=
  kdf (combinerInput t)

/-- Unambiguous framing and transcript binding for hybrid post-quantum key exchange:
under any injective (collision-resistant) KDF, two well-formed hybrid transcripts yield the same
derived session key only if all four components (`ssClassical`, `ssPQ`, `ctPQ`, `pkPQ`) are identical.
In particular, breaking or substituting either the classical or post-quantum primitive alone cannot
produce a key collision or silent downgrade. -/
def Statement : Prop :=
  ∀ {α : Type} (kdf : List UInt8 → α) (t₁ t₂ : HybridTranscript),
    (∀ x y, kdf x = kdf y → x = y) →
    WellFormed t₁ →
    WellFormed t₂ →
    combine kdf t₁ = combine kdf t₂ →
    t₁ = t₂

end Autoprize
