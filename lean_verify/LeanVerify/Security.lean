import LeanVerify.Invariants
namespace LeanVerify
theorem brahmagupta_ai_curve_price_nonzero (supply : Nat) :
    brahmagupta_aiCurvePrice supply > 0 := by
  unfold brahmagupta_aiCurvePrice brahmagupta_aiInitialPrice
  omega

theorem brahmagupta_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : brahmagupta_aiDisburse st caller amt = none := by
  simp [brahmagupta_aiDisburse, hAuth]

theorem brahmagupta_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : brahmagupta_aiDisburse st caller amt = none := by
  unfold brahmagupta_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
