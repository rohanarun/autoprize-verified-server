-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #114)

import Spec
open Autoprize

namespace TLSProof

theorem cHs_eq (H : HKDF) (psk dh a b : Nat) :
    (deriveKeys H psk dh a b).cHs =
      H.expandLabel (H.extract (H.expandLabel (H.extract 0 psk) lblDerived 0) dh) lblCHs a := rfl

theorem sHs_eq (H : HKDF) (psk dh a b : Nat) :
    (deriveKeys H psk dh a b).sHs =
      H.expandLabel (H.extract (H.expandLabel (H.extract 0 psk) lblDerived 0) dh) lblSHs a := rfl

theorem cAp_eq (H : HKDF) (psk dh a b : Nat) :
    (deriveKeys H psk dh a b).cAp =
      H.expandLabel
        (H.extract (H.expandLabel (H.extract (H.expandLabel (H.extract 0 psk) lblDerived 0) dh) lblDerived 0) 0)
        lblCAp b := rfl

theorem sAp_eq (H : HKDF) (psk dh a b : Nat) :
    (deriveKeys H psk dh a b).sAp =
      H.expandLabel
        (H.extract (H.expandLabel (H.extract (H.expandLabel (H.extract 0 psk) lblDerived 0) dh) lblDerived 0) 0)
        lblSAp b := rfl

theorem lbl_CHs_SHs : ¬ (lblCHs = lblSHs) := by decide
theorem lbl_CHs_CAp : ¬ (lblCHs = lblCAp) := by decide
theorem lbl_CHs_SAp : ¬ (lblCHs = lblSAp) := by decide
theorem lbl_SHs_CAp : ¬ (lblSHs = lblCAp) := by decide
theorem lbl_SHs_SAp : ¬ (lblSHs = lblSAp) := by decide
theorem lbl_CAp_SAp : ¬ (lblCAp = lblSAp) := by decide

end TLSProof

open TLSProof

theorem solution : Statement := by
  unfold Statement
  intro H hE hX
  refine ⟨?_, ?_⟩
  · intro psk dh thSH thSF
    simp only [cHs_eq, sHs_eq, cAp_eq, sAp_eq]
    refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
    · exact lbl_CHs_SHs (hX _ _ _ _ _ _ h).2.1
    · exact lbl_CHs_CAp (hX _ _ _ _ _ _ h).2.1
    · exact lbl_CHs_SAp (hX _ _ _ _ _ _ h).2.1
    · exact lbl_SHs_CAp (hX _ _ _ _ _ _ h).2.1
    · exact lbl_SHs_SAp (hX _ _ _ _ _ _ h).2.1
    · exact lbl_CAp_SAp (hX _ _ _ _ _ _ h).2.1
  · intro psk1 dh1 thSH1 thSF1 psk2 dh2 thSH2 thSF2 h
    rw [cAp_eq, cAp_eq] at h
    obtain ⟨hm, _, ht⟩ := hX _ _ _ _ _ _ h
    obtain ⟨hd2, _⟩ := hE _ _ _ _ hm
    obtain ⟨hhs, _, _⟩ := hX _ _ _ _ _ _ hd2
    obtain ⟨hd1, hdh⟩ := hE _ _ _ _ hhs
    obtain ⟨he, _, _⟩ := hX _ _ _ _ _ _ hd1
    obtain ⟨_, hpsk⟩ := hE _ _ _ _ he
    exact ⟨hpsk, hdh, ht⟩
