namespace Autoprize

/-- ML-KEM (FIPS 203) prime modulus q = 3329. -/
def q : Nat := 3329

/-- Pack two 12-bit polynomial coefficients `(c₀, c₁)` into 3 bytes `(b₀, b₁, b₂)` per FIPS 203 §4.2.1
(`ByteEncode₁₂`). -/
def encodePair (c₀ c₁ : Nat) : Nat × Nat × Nat :=
  (c₀ % 256, (c₀ / 256) + (c₁ % 16) * 16, c₁ / 16)

/-- Unpack 3 bytes `(b₀, b₁, b₂)` into two 12-bit coefficients and enforce FIPS 203 canonical
modulus validation (`d₀ < 3329 ∧ d₁ < 3329`) to prevent malleability. -/
def decodePair (bytes : Nat × Nat × Nat) : Option (Nat × Nat) :=
  let (b₀, b₁, b₂) := bytes
  let d₀ := b₀ + (b₁ % 16) * 256
  let d₁ := (b₁ / 16) + b₂ * 16
  if d₀ < q ∧ d₁ < q then some (d₀, d₁) else none

/-- FIPS 203 ByteEncode₁₂ / ByteDecode₁₂ contract:
1. Encoding any pair of canonical coefficients (`< 3329`) emits valid bytes (`< 256`).
2. Decoding an encoded canonical pair recovers `(c₀, c₁)` exactly.
3. Any accepted byte triple decodes to canonical coefficients (`< 3329`) whose re-encoding equals
   the original bytes (injective canonical representation). -/
def Statement : Prop :=
  (∀ (c₀ c₁ : Nat), c₀ < q → c₁ < q →
    let (b₀, b₁, b₂) := encodePair c₀ c₁
    b₀ < 256 ∧ b₁ < 256 ∧ b₂ < 256) ∧
  (∀ (c₀ c₁ : Nat), c₀ < q → c₁ < q →
    decodePair (encodePair c₀ c₁) = some (c₀, c₁)) ∧
  (∀ (b₀ b₁ b₂ d₀ d₁ : Nat),
    b₀ < 256 → b₁ < 256 → b₂ < 256 →
    decodePair (b₀, b₁, b₂) = some (d₀, d₁) →
    d₀ < q ∧ d₁ < q ∧ encodePair d₀ d₁ = (b₀, b₁, b₂))

end Autoprize
