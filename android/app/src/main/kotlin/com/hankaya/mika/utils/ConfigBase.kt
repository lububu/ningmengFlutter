package com.hankaya.mika.utils


import android.content.Context
import android.content.SharedPreferences
import com.hankaya.mika.App

/**
 * @author zc
 * @desc sharedPreferences基类
 * @time 2020/6/10 2:28 PM
 */
open class ConfigBase(
    spName: String?,
    mode: Int = Context.MODE_PRIVATE
) {
    protected val sp: SharedPreferences by lazy {
        App.context.getSharedPreferences(
            spName,
            mode
        )
    }

    fun putString(key: String?, value: String?) {
        sp.edit().putString(key, value).apply()
    }

    fun getString(key: String?, defaultValue: String?): String? {
        return sp.getString(key, defaultValue)
    }

    fun putInteger(key: String?, value: Int) {
        sp.edit().putInt(key, value).apply()
    }

    fun getInteger(key: String?, defaultValue: Int): Int {
        return sp.getInt(key, defaultValue)
    }

    fun putLong(key: String?, value: Long) {
        sp.edit().putLong(key, value).apply()
    }

    fun getLong(key: String?, defaultValue: Long): Long {
        return sp.getLong(key, defaultValue)
    }

    fun putFloat(key: String?, value: Float) {
        sp.edit().putFloat(key, value).apply()
    }

    fun getFloat(key: String?, defaultValue: Float): Float {
        return sp.getFloat(key, defaultValue)
    }

    fun putBoolean(key: String?, value: Boolean) {
        sp.edit().putBoolean(key, value).apply()
    }

    fun getBoolean(key: String?, defaultValue: Boolean): Boolean {
        return sp.getBoolean(key, defaultValue)
    }

    fun clearAllData() {
        sp.edit().clear().apply()
    }
}