# Copyright (C) 2011 The Android Open-Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# config.mk
#
# Product-specific compile-time definitions.
#

include device/qcom/msm8909/BoardConfig.mk

# Set the framebuffer size to 2 for low ram targets
NUM_FRAMEBUFFER_SURFACE_BUFFERS := 3
TARGET_ARCH_LOWMEM := true
TARGET_USES_IMS := false
#add suffix variable to uniquely identify the board
TARGET_BOARD_SUFFIX := _512

HAVE_SYNAPTICS_I2C_RMI4_FW_UPGRADE := true

#Disable below Audio-features for 512 variant
# BOARD_SUPPORTS_SOUND_TRIGGER := true

#Enable FFV
AUDIO_FEATURE_ENABLED_KEEP_ALIVE_ARM_FFV := false
AUDIO_FEATURE_ENABLED_FFV := false
BOARD_SUPPORTS_FFV_EC_THREAD_RT_PRIORITY := false
BOARD_SUPPORTS_SOUND_TRIGGER_CPU_AFFINITY_SET := false

#Enable Sound trigger Multi stage feature
AUDIO_FEATURE_ENABLED_SVA_MULTI_STAGE := false

#Enable haptic playback feature
AUDIO_FEATURE_ENABLED_HAPTIC := true

#Use dlmalloc instead of jemalloc for mallocs
MALLOC_IMPL := dlmalloc

#Enables some memory savings.
TARGET_LEAN := true

#Disable NFC
TARGET_USES_QCA_NFC := false
TARGET_ENABLE_SMARTCARD_SERVICE := false

#Disable SVA listen app
AUDIO_FEATURE_ENABLED_LISTEN := false
GET_FRAMEBUFFER_FORMAT_FROM_HWC := true
BOARD_HAL_STATIC_LIBRARIES := libhealthd.msm

#Enables IMS
TARGET_USES_IMS := true
#fota
TARGET_NEED_OEM_FOTA_META := true
ADD_RADIO_FILES ?= true

BOARD_VENDOR_KERNEL_MODULES := \
	$(KERNEL_MODULES_OUT)/audio_apr.ko \
	$(KERNEL_MODULES_OUT)/audio_wcd_core.ko \
	$(KERNEL_MODULES_OUT)/audio_stub.ko \
	$(KERNEL_MODULES_OUT)/audio_q6_notifier.ko \
	$(KERNEL_MODULES_OUT)/audio_mbhc.ko \
	$(KERNEL_MODULES_OUT)/audio_adsp_loader.ko \
	$(KERNEL_MODULES_OUT)/audio_q6.ko \
	$(KERNEL_MODULES_OUT)/audio_platform.ko \
	$(KERNEL_MODULES_OUT)/audio_wcd9xxx.ko \
	$(KERNEL_MODULES_OUT)/audio_digital_cdc.ko \
	$(KERNEL_MODULES_OUT)/audio_analog_cdc.ko \
	$(KERNEL_MODULES_OUT)/audio_machine_int_msm8909.ko
