package com.yuan.fasting.utils

import android.annotation.SuppressLint
import android.os.Handler
import android.os.Message
import android.os.SystemClock
import java.lang.ref.SoftReference
import java.util.*


/**
 * @author zc
 * @desc 心跳计时器
 * @param interval 记一次时间隔
 * @time 2021/9/21 12:17 下午
 **/
class Ticker(
    var mCountdownInterval: Long = 1000,
    var mListener: ((timeInMillisecond: Long) -> Unit)? = null
) {
    val STATE_READY = 0
    val STATE_START = 1
    val STATE_PAUSE = 2
    val STATE_CANCEL = 3

    private val MSG = 1
    private var mStartTime = 0L
    private var durationTime = 0L

    private var mState = STATE_READY
    fun start() {
        mState = STATE_START
        durationTime = 0L
        mStartTime = SystemClock.elapsedRealtime()
        mListener?.invoke(0)
        sendNext()
    }

    fun isRunning(): Boolean {
        return (mState == STATE_START) or (mState == STATE_PAUSE)
    }

    fun isPause(): Boolean {
        return mState == STATE_PAUSE
    }

    fun isStop(): Boolean {
        return mState == STATE_CANCEL
    }

    private fun sendNext() {
        getHandler().removeMessages(MSG)
        getHandler().sendMessage(getHandler().obtainMessage(MSG))
    }

    fun cancel() {
        mState = STATE_CANCEL
        getHandler().removeMessages(MSG)
    }

    fun pause() {
        if (mState != STATE_START) {
            return
        }
        mState = STATE_PAUSE
        val curr = SystemClock.elapsedRealtime()
        durationTime = curr - mStartTime
        removeNext()
    }

    fun resume() {
        if (mState != STATE_PAUSE) {
            return
        }
        mState = STATE_START
        val curr = SystemClock.elapsedRealtime()
        mStartTime = curr - durationTime
        sendNext()
    }

    fun getTickCount(): Long {
        val curr = SystemClock.elapsedRealtime()
        return (curr - mStartTime) / mCountdownInterval
    }

    private fun removeNext() {
        getHandler().removeMessages(MSG)
    }

    var mSoftReference: SoftReference<Handler>? = null

    private fun getHandler(): Handler {
        if (mSoftReference?.get() == null) {
            mSoftReference = SoftReference(@SuppressLint("HandlerLeak")
            object : Handler() {
                override fun handleMessage(msg: Message) {
                    synchronized(this@Ticker) {
                        if (mState != STATE_START) {
                            return
                        }
                        val lastTickStart = SystemClock.elapsedRealtime()
                        val interval = lastTickStart - mStartTime
                        mListener?.invoke(interval)
                        val lastTickDuration =
                            SystemClock.elapsedRealtime() - mStartTime
                        var delay: Long =
                            mCountdownInterval - (lastTickDuration % mCountdownInterval)

                        while (delay < 0) delay += mCountdownInterval

                        sendMessageDelayed(obtainMessage(MSG), delay)
                    }
                }
            })
        }
        return mSoftReference?.get()!!
    }

}