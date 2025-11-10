package com.hankaya.mika.utils

import android.content.Context
import android.graphics.Color
import android.util.TypedValue
import android.view.Gravity
import android.widget.TextView
import android.widget.Toast

/**
 * 弹出Toast提示。
 *
 * @param duration 显示消息的时间  Either {@link #LENGTH_SHORT} or {@link #LENGTH_LONG}
 */
fun CharSequence.showToast(context: Context, duration: Int = Toast.LENGTH_SHORT) {
    val toast = Toast.makeText(context, null, duration)
    toast.setText(this)
    toast.show()
}

fun CharSequence.showLongToast(context: Context) {
    val toast = Toast.makeText(context, null, Toast.LENGTH_LONG)
    toast.setText(this)
    toast.show()
}



