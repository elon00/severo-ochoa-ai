import LeanVerify.Invariants
namespace LeanVerify
theorem severo_ochoa_ai_curve_price_nonzero (supply : Nat) :
    severo_ochoa_aiCurvePrice supply > 0 := by
  unfold severo_ochoa_aiCurvePrice severo_ochoa_aiInitialPrice
  omega

theorem severo_ochoa_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : severo_ochoa_aiDisburse st caller amt = none := by
  simp [severo_ochoa_aiDisburse, hAuth]

theorem severo_ochoa_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : severo_ochoa_aiDisburse st caller amt = none := by
  unfold severo_ochoa_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
