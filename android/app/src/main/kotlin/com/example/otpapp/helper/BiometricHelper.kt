package com.example.otpapp.helper

import android.content.Context
import androidx.biometric.BiometricPrompt
import androidx.biometric.BiometricManager
import androidx.biometric.BiometricManager.Authenticators.BIOMETRIC_STRONG
import androidx.biometric.BiometricManager.Authenticators.DEVICE_CREDENTIAL

class BiometricHelper(val context: Context) {
    // BioMetric 관리 객체
    private val biometricManager = BiometricManager.from(context)

    // canAuthenticate: 지금 이 기기에서 생체인증을 쓸 수 있는지 확인해주는 함수
    // 상태 코드를 리턴함
    fun checkDeviceBio(): Int =
        biometricManager.canAuthenticate(BIOMETRIC_STRONG or DEVICE_CREDENTIAL)

    // 생체 지문 인식 보여주는 창
    fun showFingering() {
        // 보여질 생체 인증 팝업 객체ㅎ
        val biometricPrompt = BiometricPrompt.PromptInfo.Builder()
            .setTitle("OTP 지문 인식")
            .setSubtitle("디바이스 센서에 지문을 확인해주세요.")
            .setAllowedAuthenticators(BIOMETRIC_STRONG or DEVICE_CREDENTIAL)
            .build()
    }
}