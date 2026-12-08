-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #58)

import Spec
import Std

open Autoprize

private def avoids (sep : UInt8) (xs : List UInt8) := ∀ b ∈ xs, b ≠ sep

private theorem splitLine (xs tail : List UInt8) (h : avoids cr xs) :
    splitCRLF (xs ++ cr :: lf :: tail) = some (xs, tail) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : avoids cr xs := fun b hb => h b (by simp [hb])
    specialize ih hx
    cases xs with
    | nil => simp [splitCRLF, ha]
    | cons b xs =>
      simp only [List.cons_append] at ih ⊢
      rw [splitCRLF]
      simp [ha, ih]

private theorem splitAtByte (sep : UInt8) (xs tail : List UInt8) (h : avoids sep xs) :
    splitByte sep (xs ++ sep :: tail) = some (xs, tail) := by
  induction xs with
  | nil => simp [splitByte]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : avoids sep xs := fun b hb => h b (by simp [hb])
    simp [splitByte, ha, ih hx]

private theorem tokenSafe {xs : List UInt8} (h : validToken xs = true) :
    xs ≠ [] ∧ avoids cr xs ∧ avoids sp xs ∧ avoids colon xs := by
  simp [validToken, List.all_eq_true, Bool.and_eq_true] at h
  exact ⟨h.1, fun b hb => (h.2 b hb).1.1.1.1, fun b hb => (h.2 b hb).1.1.2,
    fun b hb => (h.2 b hb).1.2⟩

private theorem valSafe {xs : List UInt8} (h : noCRLF xs = true) : avoids cr xs := by
  simp [noCRLF, List.all_eq_true, Bool.and_eq_true] at h
  exact fun b hb => (h b hb).1.1

private theorem decimalAux (fuel n : Nat) (acc : List UInt8) (hf : n < fuel)
    (ha : avoids cr acc) :
    let out := natToAsciiAux fuel n acc
    out ≠ [] ∧ avoids cr out ∧ asciiToNatAux out 0 = asciiToNatAux acc n := by
  induction fuel generalizing n acc with
  | zero => omega
  | succ f ih =>
    let d := UInt8.ofNat (48 + n % 10)
    have hd : d.toNat = 48 + n % 10 := UInt8.toNat_ofNat_of_lt' (by change 48 + n % 10 < 256; omega)
    have hcr : d ≠ cr := by
      intro h
      have := congrArg UInt8.toNat h
      change d.toNat = 13 at this
      omega
    have hacc : avoids cr (d :: acc) := by
      intro b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · exact hcr
      · exact ha b hb
    have hdigit : 48 ≤ d.toNat ∧ d.toNat ≤ 57 := by omega
    change (if n < 10 then d :: acc else natToAsciiAux f (n / 10) (d :: acc)) ≠ [] ∧ _
    by_cases hn : n < 10
    · simp only [natToAsciiAux, ite_eq_left hn]
      change _ ∧ avoids cr (d :: acc) ∧ asciiToNatAux (d :: acc) 0 = _
      refine ⟨by simp, hacc, ?_⟩
      rw [asciiToNatAux, ite_eq_left hdigit]
      congr 1
      omega
    · have hrec := ih (n/10) (d::acc) (by omega) hacc
      have heq : n / 10 * 10 + (d.toNat - 48) = n := by omega
      simpa only [natToAsciiAux, ite_eq_right hn, asciiToNatAux, ite_eq_left hdigit, heq] using hrec

private theorem decimal (n : Nat) :
    avoids cr (natToAscii n) ∧ asciiToNat (natToAscii n) = some n := by
  obtain ⟨hne, hs, hh⟩ := decimalAux (n+1) n [] (by omega) (by simp [avoids])
  refine ⟨hs, ?_⟩
  change asciiToNat (natToAsciiAux (n+1) n []) = some n
  cases he : natToAsciiAux (n+1) n [] with
  | nil => exact False.elim (hne he)
  | cons b bs => simpa only [asciiToNat, asciiToNatAux.eq_1, he] using hh

private def safeHeader (kv : List UInt8 × List UInt8) :=
  avoids cr kv.1 ∧ avoids colon kv.1 ∧ avoids cr kv.2

private def headerLine (kv : List UInt8 × List UInt8) :=
  kv.1 ++ colon :: sp :: kv.2

private theorem headerLineSafe (kv) (h : safeHeader kv) : avoids cr (headerLine kv) := by
  intro b hb
  simp [headerLine] at hb
  rcases hb with hk | rfl | rfl | hv
  · exact h.1 b hk
  · decide
  · decide
  · exact h.2.2 b hv

private theorem headerLineNonempty (kv) : headerLine kv ≠ [] := by simp [headerLine]

private theorem readHeaders (hs : List (List UInt8 × List UInt8)) (tail : List UInt8) (fuel : Nat)
    (valid : ∀ kv ∈ hs, safeHeader kv) (enough : hs.length < fuel) :
    parseHeaders fuel (hs.flatMap encodeHeader ++ cr :: lf :: tail) = some (hs, tail) := by
  induction hs generalizing fuel with
  | nil =>
    cases fuel with
    | zero => simp at enough
    | succ f => rfl
  | cons kv hs ih =>
    cases fuel with
    | zero => omega
    | succ f =>
      have hkv := valid kv (by simp)
      let rest := hs.flatMap encodeHeader ++ cr :: lf :: tail
      have hline : splitCRLF (headerLine kv ++ cr :: lf :: rest) = some (headerLine kv, rest) :=
        splitLine _ _ (headerLineSafe kv hkv)
      have hkey : splitByte colon (headerLine kv) = some (kv.1, sp :: kv.2) :=
        splitAtByte _ _ _ hkv.2.1
      have hr := ih f (fun x hx => valid x (by simp [hx])) (by simpa using enough)
      have eqb : (kv :: hs).flatMap encodeHeader ++ cr :: lf :: tail =
          headerLine kv ++ cr :: lf :: rest := by simp [headerLine, encodeHeader, rest, List.append_assoc]
      rw [eqb, parseHeaders, hline]
      generalize he : headerLine kv = line at hkey ⊢
      cases line with
      | nil => exact (headerLineNonempty kv he).elim
      | cons b bs => simp [hkey, rest, hr]

private theorem headersLength (hs : List (List UInt8 × List UInt8)) :
    hs.length ≤ (hs.flatMap encodeHeader).length := by
  induction hs with
  | nil => simp
  | cons kv hs ih =>
    simp only [List.length_cons, List.flatMap_cons, List.length_append]
    have hp : (encodeHeader kv).length > 0 := by simp [encodeHeader]; omega
    omega

private theorem parseReq (r : HttpReq) (tail : List UInt8) (h : validReq r = true) :
    parseOneReq (encodeReq r ++ tail) = some (r, tail) := by
  obtain ⟨⟨hm, ht⟩, hhs⟩ : (validToken r.method = true ∧ validToken r.target = true) ∧
      ∀ kv ∈ r.headers, validToken kv.1 = true ∧ noCRLF kv.2 = true := by
    simpa [validReq, List.all_eq_true] using h
  let line := r.method ++ sp :: r.target
  let hs := (clName, natToAscii r.body.length) :: r.headers
  let rest := hs.flatMap encodeHeader ++ cr :: lf :: (r.body ++ tail)
  have hl : avoids cr line := by
    intro b hb
    simp [line] at hb
    rcases hb with h | rfl | h
    · exact (tokenSafe hm).2.1 b h
    · decide
    · exact (tokenSafe ht).2.1 b h
  have hlEq := splitLine line rest hl
  have hsp : splitByte sp line = some (r.method, r.target) := splitAtByte _ _ _ (tokenSafe hm).2.2.1
  have hv : ∀ kv ∈ hs, safeHeader kv := by
    intro kv hkv
    rcases List.mem_cons.mp hkv with rfl | h
    · exact ⟨by change avoids cr clName; simp [avoids, clName, cr], by change avoids colon clName; simp [avoids, clName, colon], (decimal _).1⟩
    · have hv := hhs kv h
      exact ⟨(tokenSafe hv.1).2.1, (tokenSafe hv.1).2.2.2, valSafe hv.2⟩
  have hlen : hs.length < rest.length + 1 := by
    have := headersLength hs
    simp only [rest, List.length_append, List.length_cons]; omega
  have hp := readHeaders hs (r.body ++ tail) (rest.length + 1) hv hlen
  have he : encodeReq r ++ tail = line ++ cr :: lf :: rest := by
    simp [encodeReq, line, rest, hs, List.append_assoc]
  change parseHeaders (rest.length + 1) rest = _ at hp
  simp only [he, parseOneReq, hlEq, hsp, hp]
  simp [hs, (decimal r.body.length).2]

private theorem readStream (rs : List HttpReq) (fuel : Nat)
    (h : ∀ r ∈ rs, validReq r = true) (hf : rs.length ≤ fuel) :
    parseStreamAux fuel (encodeStream rs) = some rs := by
  induction rs generalizing fuel with
  | nil => cases fuel <;> rfl
  | cons r rs ih =>
    cases fuel with
    | zero => simp at hf
    | succ f =>
      have hn : encodeReq r ++ encodeStream rs ≠ [] := by simp [encodeReq]
      have hp := parseReq r (encodeStream rs) (h r (by simp))
      have hr := ih f (fun x hx => h x (by simp [hx])) (by simpa using hf)
      change parseStreamAux (f+1) (encodeReq r ++ encodeStream rs) = _
      generalize he : encodeReq r ++ encodeStream rs = stream at hn hp ⊢
      cases stream with
      | nil => contradiction
      | cons b bs => simp [parseStreamAux, hp, hr]

theorem solution : Autoprize.Statement := by
  intro rs h
  apply readStream rs _ h
  have : rs.length ≤ (encodeStream rs).length := by
    clear h
    induction rs with
    | nil => simp
    | cons r rs ih =>
      change (r :: rs).length ≤ (encodeReq r ++ encodeStream rs).length
      simp only [List.length_cons, List.length_append]
      have hp : 0 < (encodeReq r).length := by simp [encodeReq]; omega
      omega
  omega
