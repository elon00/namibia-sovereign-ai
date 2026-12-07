import LeanVerify.Transitions
namespace LeanVerify
def namibia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= namibia_sovereign_aiQuotaCap
end LeanVerify
