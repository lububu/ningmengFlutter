package com.hankaya.mika.utils

object AppSetting : ConfigBase("app_setting") {

    var agreementPrivacy: Boolean
        get() {
            return getBoolean("agreementPrivacy", false);
        }
        set(value) {
            putBoolean("agreementPrivacy", value)
        }

    var oaid: String
        get() {
            return getString("oaid", "") ?: "";
        }
        set(value) {
            putString("oaid", value)
        }
}