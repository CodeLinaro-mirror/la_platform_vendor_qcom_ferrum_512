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


#Enable minimal font set for resource constraint devics
SMALLER_FONT_FOOTPRINT := true
MINIMAL_FONT_FOOTPRINT := true


# Set the framebuffer size to 2 for low ram targets
NUM_FRAMEBUFFER_SURFACE_BUFFERS := 3
TARGET_ARCH_LOWMEM := true
#add suffix variable to uniquely identify the board
TARGET_BOARD_SUFFIX := _512

TARGET_LDPRELOAD := libNimsWrap.so
HAVE_SYNAPTICS_I2C_RMI4_FW_UPGRADE := true
BOARD_USES_EXTN_AUDIO_POLICY_MANAGER := true
AUDIO_FEATURE_ENABLED_LISTEN := false
GET_FRAMEBUFFER_FORMAT_FROM_HWC := true
TARGET_USES_16BPPSURFACE_FOR_OPAQUE := true

#Enables some memory savings.
TARGET_LEAN := true
TARGET_USES_QCA_NFC := false
