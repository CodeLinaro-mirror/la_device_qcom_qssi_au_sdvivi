#include device/google/sdv/sdv_ivi_base/BoardConfig.mk
include device/qcom/qssi_au/BoardConfig.mk
SDV_RPC_INTERFACE := sdv_rpc

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += device/qcom/qssi_au_sdvivi/sepolicy/system_ext/private

PRODUCT_PUBLIC_SEPOLICY_DIRS += device/qcom/qssi_au_sdvivi/sepolicy/product/public
PRODUCT_PRIVATE_SEPOLICY_DIRS += device/qcom/qssi_au_sdvivi/sepolicy/product/private
BOARD_PRODUCT_SEPOLICY_PREBUILT_DIRS += device/qcom/qssi_au_sdvivi/sepolicy/product

# Configure the IVI SD agent to load ACL file mappings for authorization.
$(call soong_config_set,sdv_authz,acl_provider_type,ivi_acl_provider)
