import LeanVerify.Correctness
namespace LeanVerify
def severo_ochoa_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (severo_ochoa_aiDisburse severo_ochoa_aiInitReserve 7 200).isSome = true := by decide
example : severo_ochoa_aiDisburse severo_ochoa_aiInitReserve 9 200 = none := by decide
example : severo_ochoa_aiDisburse severo_ochoa_aiInitReserve 7 600 = none := by decide
end LeanVerify
