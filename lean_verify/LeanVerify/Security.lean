import LeanVerify.Invariants
namespace LeanVerify
theorem namibia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : namibia_sovereign_aiExecute st n c sig = none := by
  simp [namibia_sovereign_aiExecute, hP]

theorem namibia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    namibia_sovereign_aiExecute st n c false = none := by
  simp [namibia_sovereign_aiExecute]

theorem namibia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : namibia_sovereign_aiExecute st n c sig = none := by
  unfold namibia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
