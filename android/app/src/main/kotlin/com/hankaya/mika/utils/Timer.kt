package com.hankaya.mika.utils


import android.os.Handler
import android.os.Message
import android.os.SystemClock

class Timer(
    var mMillisInFuture: Long,
    var mCountdownInterval: Long,
    listenerBuilder: (ListenerBuilder.() -> Unit)
) {

    private var mListener: ListenerBuilder? = null

    private var mStopTimeInFuture: Long = 0

    /**
     * boolean representing if the timer was cancelled
     */
    private var mCancelled = false


    /**
     * Cancel the countdown.
     */
    @Synchronized
    fun cancel() {
        mCancelled = true
        isStarted = false
        mHandler.removeMessages(MSG)
    }

    /**
     * Start the countdown.
     */
    @Synchronized
    fun start(): Timer {
        mCancelled = false
        if (mMillisInFuture <= 0) {
            mListener?.mFinishAction?.invoke()
            isStarted = false
            return this
        }
        isStarted = true
        mStopTimeInFuture = SystemClock.elapsedRealtime() + mMillisInFuture
        mHandler.removeMessages(MSG)
        mHandler.sendMessage(mHandler.obtainMessage(MSG))
        return this
    }


    private val MSG = 1

    var isStarted = false

    // handles counting down
    val mHandler: Handler by lazy {
        object : Handler() {
            override fun handleMessage(msg: Message) {
                synchronized(this@Timer) {
                    if (mCancelled) {
                        return
                    }
                    val millisLeft =
                        mStopTimeInFuture - SystemClock.elapsedRealtime()
                    if (millisLeft <= 0) {
                        mListener?.mFinishAction?.invoke()
                        isStarted = false
                    } else {
                        val lastTickStart = SystemClock.elapsedRealtime()
                        mListener?.mTickAction?.invoke(millisLeft)

                        // take into account user's onTick taking time to execute
                        val lastTickDuration =
                            SystemClock.elapsedRealtime() - lastTickStart
                        var delay: Long
                        if (millisLeft < mCountdownInterval) {
                            // just delay until done
                            delay = millisLeft - lastTickDuration

                            // special case: user's onTick took more than interval to
                            // complete, trigger onFinish without delay
                            if (delay < 0) delay = 0
                        } else {
                            delay = mCountdownInterval - lastTickDuration

                            // special case: user's onTick took more than interval to
                            // complete, skip to next interval
                            while (delay < 0) delay += mCountdownInterval
                        }
                        sendMessageDelayed(obtainMessage(MSG), delay)
                    }
                }
            }
        }
    }

    init {
        listenerBuilder.let { block ->
            mListener = ListenerBuilder().also(block)
        }
    }


    inner class ListenerBuilder {
        internal var mTickAction: ((millis: Long) -> Unit)? = null
        internal var mFinishAction: (() -> Unit)? = null

        fun onTick(action: (millis: Long) -> Unit) {
            mTickAction = action
        }

        fun onFinish(action: () -> Unit) {
            mFinishAction = action
        }
    }

}