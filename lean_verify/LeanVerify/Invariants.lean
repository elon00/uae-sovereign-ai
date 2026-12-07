import LeanVerify.Transitions
namespace LeanVerify
def uae_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= uae_sovereign_aiQuotaCap
end LeanVerify
