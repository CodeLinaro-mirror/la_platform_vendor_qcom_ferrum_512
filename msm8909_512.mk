TARGET_USES_QCOM_BSP := true

ifeq ($(TARGET_USES_QCOM_BSP), true)
# Add QC Video Enhancements flag
TARGET_ENABLE_QC_AV_ENHANCEMENTS := true
endif #TARGET_USES_QCOM_BSP

#Override media_codecs.xml for msm8909_512 non c2k build
ifeq ($(TARGET_ENABLE_QC_AV_ENHANCEMENTS), true)
PRODUCT_COPY_FILES += device/qcom/msm8909_512/media/media_codecs_8909_512.xml:system/etc/media_codecs.xml
PRODUCT_COPY_FILES += device/qcom/msm8909_512/media/media_profiles_8909_512.xml:system/etc/media_profiles.xml
endif

$(call inherit-product, frameworks/native/build/phone-hdpi-512-dalvik-heap.mk)

PRODUCT_COPY_FILES += \
       device/qcom/msm8909_512/mixer_paths_skuc.xml:system/etc/mixer_paths_skuc.xml

PRODUCT_COPY_FILES += \
       device/qcom/msm8909_512/mixer_paths_qrd_skub.xml:system/etc/mixer_paths_qrd_skub.xml
$(call inherit-product, device/qcom/msm8909/msm8909.mk)

#QTIC flag
-include $(QCPATH)/common/config/qtic-config.mk

#spec service
PRODUCT_PACKAGES += init.qti.carrier.rc

PRODUCT_NAME := msm8909_512
PRODUCT_DEVICE := msm8909_512
MULTI_LANG_ENGINE := REVERIE

PRODUCT_PACKAGE_OVERLAYS := $(QCPATH)/qrdplus/globalization/multi-language/res-overlay \
                            $(PRODUCT_PACKAGE_OVERLAYS)

PRODUCT_LOCALES += hi_IN bn_IN ml_IN mr_IN ta_IN te_IN kn_IN gu_IN pa_IN ur_IN or_IN as_IN ks_IN ne_NP sd_IN sa_IN doi_IN brx_IN mni_IN sat_IN kok_IN mai_IN
