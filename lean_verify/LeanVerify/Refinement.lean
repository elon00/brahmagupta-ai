import LeanVerify.Correctness
namespace LeanVerify
def brahmagupta_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (brahmagupta_aiDisburse brahmagupta_aiInitReserve 7 200).isSome = true := by decide
example : brahmagupta_aiDisburse brahmagupta_aiInitReserve 9 200 = none := by decide
example : brahmagupta_aiDisburse brahmagupta_aiInitReserve 7 600 = none := by decide
end LeanVerify
