-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #24)

import Spec

namespace Autoprize

private theorem hexVal?_digitChar (d : Nat) (hd : d < 16) : hexVal? (Nat.digitChar d) = some d := by
  match d with
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
  | 3 => rfl
  | 4 => rfl
  | 5 => rfl
  | 6 => rfl
  | 7 => rfl
  | 8 => rfl
  | 9 => rfl
  | 10 => rfl
  | 11 => rfl
  | 12 => rfl
  | 13 => rfl
  | 14 => rfl
  | 15 => rfl
  | n + 16 => omega

private theorem digitChar_ne_cr (d : Nat) (hd : d < 16) : Nat.digitChar d ≠ '\r' := by
  match d with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | 3 => decide
  | 4 => decide
  | 5 => decide
  | 6 => decide
  | 7 => decide
  | 8 => decide
  | 9 => decide
  | 10 => decide
  | 11 => decide
  | 12 => decide
  | 13 => decide
  | 14 => decide
  | 15 => decide
  | n + 16 => omega

private def foldHex (acc : Nat) (cs : List Char) : Option Nat :=
  cs.foldlM (fun a c => (hexVal? c).map (a * 16 + ·)) acc

private theorem foldHex_nil (acc : Nat) : foldHex acc [] = some acc := rfl

private theorem foldHex_cons_some (acc v : Nat) (c : Char) (cs : List Char)
    (hc : hexVal? c = some v) :
    foldHex acc (c :: cs) = foldHex (acc * 16 + v) cs := by
  simp [foldHex, List.foldlM, hc]

private theorem toDigitsCore_ne_nil :
    ∀ fuel n ds, (fuel > 0 ∨ ds ≠ []) → Nat.toDigitsCore 16 fuel n ds ≠ []
  | 0, _, _, Or.inl h => by omega
  | 0, _, ds, Or.inr h => by rw [Nat.toDigitsCore.eq_1]; exact h
  | fuel + 1, n, ds, _ => by
    rw [Nat.toDigitsCore.eq_2]
    split
    · exact List.cons_ne_nil _ _
    · exact toDigitsCore_ne_nil fuel (n / 16) _ (Or.inr (List.cons_ne_nil _ _))

private theorem toDigitsCore_no_cr :
    ∀ fuel n ds, (∀ c ∈ ds, c ≠ '\r') → ∀ c ∈ Nat.toDigitsCore 16 fuel n ds, c ≠ '\r'
  | 0, _, ds, hds, c, hc => by
    rw [Nat.toDigitsCore.eq_1] at hc
    exact hds c hc
  | fuel + 1, n, ds, hds, c, hc => by
    rw [Nat.toDigitsCore.eq_2] at hc
    have hd : Nat.digitChar (n % 16) ≠ '\r' := digitChar_ne_cr (n % 16) (Nat.mod_lt n (by decide))
    have hds' : ∀ x ∈ (n % 16).digitChar :: ds, x ≠ '\r' := by
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hd
      · exact hds x hx
    split at hc
    · exact hds' c hc
    · exact toDigitsCore_no_cr fuel (n / 16) _ hds' c hc

private theorem foldHex_toDigitsCore :
    ∀ fuel n ds, n < fuel → foldHex 0 (Nat.toDigitsCore 16 fuel n ds) = foldHex n ds
  | 0, n, _, h => by omega
  | fuel + 1, n, ds, h => by
    rw [Nat.toDigitsCore.eq_2]
    have hmod : hexVal? (Nat.digitChar (n % 16)) = some (n % 16) :=
      hexVal?_digitChar (n % 16) (Nat.mod_lt n (by decide))
    split
    · next hdiv =>
      rw [foldHex_cons_some 0 (n % 16) _ ds hmod]
      have hn : 0 * 16 + n % 16 = n := by omega
      rw [hn]
    · next hdiv =>
      have hlt : n / 16 < fuel := by omega
      rw [foldHex_toDigitsCore fuel (n / 16) ((n % 16).digitChar :: ds) hlt]
      rw [foldHex_cons_some (n / 16) (n % 16) _ ds hmod]
      have hn : n / 16 * 16 + n % 16 = n := by omega
      rw [hn]

private theorem toHex_ne_nil (n : Nat) : toHex n ≠ [] :=
  toDigitsCore_ne_nil (n + 1) n [] (Or.inl (Nat.succ_pos n))

private theorem toHex_no_cr (n : Nat) : ∀ c ∈ toHex n, c ≠ '\r' :=
  toDigitsCore_no_cr (n + 1) n [] (fun _ h => nomatch h)

private theorem ofHex?_toHex (n : Nat) : ofHex? (toHex n) = some n := by
  unfold ofHex?
  rw [ite_eq_right (fun h => absurd h (toHex_ne_nil n))]
  change foldHex 0 (toHex n) = some n
  unfold toHex Nat.toDigits
  rw [foldHex_toDigitsCore (n + 1) n [] (Nat.lt_succ_self n)]
  rfl

private theorem takeWhile_append_cr (xs ys : List Char) (h : ∀ c ∈ xs, c ≠ '\r') :
    (xs ++ '\r' :: ys).takeWhile (· ≠ '\r') = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : decide (x ≠ '\r') = true := decide_eq_true (h x (List.mem_cons_self ..))
    have hxs : ∀ c ∈ xs, c ≠ '\r' := fun c hc => h c (List.mem_cons_of_mem _ hc)
    simp only [List.cons_append, List.takeWhile_cons, hx, ↓reduceIte, ih hxs]

private theorem dropWhile_append_cr (xs ys : List Char) (h : ∀ c ∈ xs, c ≠ '\r') :
    (xs ++ '\r' :: ys).dropWhile (· ≠ '\r') = '\r' :: ys := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : decide (x ≠ '\r') = true := decide_eq_true (h x (List.mem_cons_self ..))
    have hxs : ∀ c ∈ xs, c ≠ '\r' := fun c hc => h c (List.mem_cons_of_mem _ hc)
    simp only [List.cons_append, List.dropWhile_cons, hx, ↓reduceIte, ih hxs]

private theorem flatten_filter_ne_nil (chunks : List (List Char)) :
    (chunks.filter (· ≠ [])).flatten = chunks.flatten := by
  induction chunks with
  | nil => rfl
  | cons c cs ih =>
    by_cases hc : c = []
    · subst hc
      have hnil : decide (([] : List Char) ≠ []) = false := rfl
      simp only [List.filter_cons, hnil, Bool.false_eq_true, ↓reduceIte, List.flatten_cons, List.nil_append, ih]
    · simp only [List.filter_cons, decide_eq_true hc, ↓reduceIte, List.flatten_cons, ih]

private theorem length_le_flatMap_encodeChunk (cs : List (List Char)) :
    cs.length ≤ (cs.flatMap encodeChunk).length := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    simp only [List.length_cons, List.flatMap_cons, List.length_append]
    have henc : 1 ≤ (encodeChunk c).length := by
      unfold encodeChunk crlf
      simp
      omega
    omega

private theorem decodeAux_encode :
    ∀ (cs : List (List Char)) (fuel : Nat) (body : List Char),
      (∀ c ∈ cs, c ≠ []) →
      cs.length < fuel →
      decodeAux fuel (cs.flatMap encodeChunk ++ ['0'] ++ crlf ++ crlf) body =
        some (body ++ cs.flatten)
  | [], 0, _, _, hfuel => by omega
  | [], fuel + 1, body, _, _ => by
    simp [decodeAux, crlf, ofHex?, hexVal?, List.takeWhile, List.dropWhile, List.foldlM]
  | c :: cs, 0, _, _, hfuel => by omega
  | c :: cs, fuel + 1, body, hne, hfuel => by
    have hc_ne : c ≠ [] := hne c (List.mem_cons_self ..)
    have hcs_ne : ∀ x ∈ cs, x ≠ [] := fun x hx => hne x (List.mem_cons_of_mem _ hx)
    have hclen : ∃ n : Nat, c.length = n + 1 := by
      cases c with
      | nil => exact absurd rfl hc_ne
      | cons a as => exact ⟨as.length, rfl⟩
    rcases hclen with ⟨n, hn⟩
    let next := cs.flatMap encodeChunk ++ ['0'] ++ crlf ++ crlf
    have hinput :
        ((c :: cs).flatMap encodeChunk ++ ['0'] ++ crlf ++ crlf) =
          toHex c.length ++ '\r' :: '\n' :: (c ++ '\r' :: '\n' :: next) := by
      simp [next, encodeChunk, crlf, List.append_assoc]
    rw [hinput]
    unfold decodeAux
    dsimp only
    rw [takeWhile_append_cr (toHex c.length) _ (toHex_no_cr c.length)]
    rw [dropWhile_append_cr (toHex c.length) _ (toHex_no_cr c.length)]
    rw [ofHex?_toHex c.length, hn]
    have hnotlt : ¬ (c ++ '\r' :: '\n' :: next).length < n + 1 := by
      simp [hn]
    have hdrop : (c ++ '\r' :: '\n' :: next).drop (n + 1) = '\r' :: '\n' :: next := by
      rw [← hn, List.drop_left]
    have htake : (c ++ '\r' :: '\n' :: next).take (n + 1) = c := by
      rw [← hn, List.take_left]
    simp only [ite_eq_right (fun h => absurd h hnotlt), hdrop, htake]
    have hfuel' : cs.length < fuel := by
      simp only [List.length_cons] at hfuel
      omega
    rw [decodeAux_encode cs fuel (body ++ c) hcs_ne hfuel']
    simp [List.append_assoc]

end Autoprize

theorem solution : Autoprize.Statement := by
  intro chunks
  unfold Autoprize.decode Autoprize.encode
  have hne : ∀ c ∈ chunks.filter (· ≠ []), c ≠ [] := by
    intro c hc
    simpa using (List.mem_filter.mp hc).2
  have hfuel : (chunks.filter (· ≠ [])).length <
      ((chunks.filter (· ≠ [])).flatMap Autoprize.encodeChunk ++ ['0'] ++ Autoprize.crlf ++ Autoprize.crlf).length + 1 := by
    have h1 := Autoprize.length_le_flatMap_encodeChunk (chunks.filter (· ≠ []))
    simp only [List.length_append]
    omega
  rw [Autoprize.decodeAux_encode (chunks.filter (· ≠ [])) _ [] hne hfuel]
  rw [List.nil_append, Autoprize.flatten_filter_ne_nil]
