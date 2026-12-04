import LeanVerify.Correctness
namespace LeanVerify
def tpmguardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tpmguardMint tpmguardInit 2 (2 * tpmguardUnitCostWei)).isSome = true := by decide
example : tpmguardMint { tpmguardInit with locked := 2 } 1 tpmguardUnitCostWei = none := by decide
example : tpmguardAcceptOwner tpmguardInit 0 = none := by decide
end LeanVerify
