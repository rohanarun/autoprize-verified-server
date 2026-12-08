-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #60)

import Spec

open Autoprize

namespace TLSProof

private def Origin (C : Crypto) (ss : List ServerSession) (sid sig : Nat) : Prop :=
  ∃ s ∈ ss, s.serverId = sid ∧ sig = C.sign sid (C.thash s.tr)

private def Partner (ss : List ServerSession) (cs : ClientSession) : Prop :=
  ∃ s ∈ ss, s.serverId = cs.tr.serverId ∧ s.tr = cs.tr ∧
    s.tr.sh.suite ∈ cs.tr.ch.suites ∧ s.key = cs.key

private structure Valid (C : Crypto) (honest : Nat → Prop) (s : NetState) : Prop where
  signature : ∀ sid sig, Msg.cv sid sig ∈ s.net → honest sid → Origin C s.servers sid sig
  key : ∀ ss ∈ s.servers,
    ss.key = C.kdf (C.dh ss.tr.sh.dhPub ss.tr.ch.dhPub) (C.thash ss.tr)
  client : ∀ cs ∈ s.clients, honest cs.tr.serverId → Partner s.servers cs

private theorem invariant (C : Crypto) (honest : Nat → Prop)
    (hashInj : ∀ a b, C.thash a = C.thash b → a = b)
    (signInj : ∀ sid a b, C.sign sid a = C.sign sid b → a = b)
    (dhComm : ∀ a b, C.dh a b = C.dh b a) {s : NetState} (reach : Reachable C honest s) :
    Valid C honest s := by
  induction reach with
  | init =>
    exact ⟨by simp [initNet], by simp [initNet], by simp [initNet]⟩
  | step _ step ih =>
    cases step with
    | sendCH ch =>
      refine ⟨?_, ih.key, ih.client⟩
      intro sid sig hm
      exact ih.signature sid sig (by simpa using hm)
    | serverRespond sid priv nonce suite ch _ _ =>
      constructor
      · intro id sig hm hh
        simp [mkServerStep] at hm
        rcases hm with ⟨rfl, rfl⟩ | old
        · exact ⟨_, List.Mem.head _, rfl, rfl⟩
        · obtain ⟨ss, hs, same, signed⟩ := ih.signature id sig old hh
          exact ⟨ss, List.Mem.tail _ hs, same, signed⟩
      · intro ss hm
        rcases List.mem_cons.mp hm with rfl | old
        · rfl
        · exact ih.key _ old
      · intro cs hm hh
        obtain ⟨ss, hs, props⟩ := ih.client cs hm hh
        exact ⟨ss, List.Mem.tail _ hs, props⟩
    | clientFinish priv sid ch sh pub suite _ _ cv _ =>
      refine ⟨ih.signature, ih.key, ?_⟩
      intro cs hm hh
      rcases List.mem_cons.mp hm with rfl | old
      · let tr : Transcript := ⟨ch, sh, sid⟩
        obtain ⟨ss, hs, id, signed⟩ :=
          ih.signature sid (C.sign sid (C.thash tr)) cv hh
        have ts : ss.tr = tr := (hashInj _ _ (signInj sid _ _ signed)).symm
        refine ⟨ss, hs, id, ts, ?_, ?_⟩
        · simpa [ts, tr] using suite
        · rw [ih.key _ hs, ts]
          change C.kdf (C.dh sh.dhPub ch.dhPub) (C.thash tr) =
            C.kdf (C.dh priv sh.dhPub) (C.thash tr)
          rw [pub, dhComm sh.dhPub priv]
      · exact ih.client _ old hh
    | advInject msg noForge =>
      refine ⟨?_, ih.key, ih.client⟩
      intro sid sig hm hh
      rcases List.mem_cons.mp hm with eq | old
      · exact noForge sid sig eq.symm hh
      · exact ih.signature sid sig old hh

end TLSProof

theorem solution : Autoprize.Statement := by
  intro C honest s hashInj signInj dhComm reach
  exact (TLSProof.invariant C honest hashInj signInj dhComm reach).client
