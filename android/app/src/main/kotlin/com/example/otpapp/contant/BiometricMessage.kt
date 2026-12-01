package com.example.otpapp.contant

import androidx.biometric.BiometricManager

enum class BiometricMessage(val status: Int, val message: String) {
    NO_HARDWARE(BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE, "현재 사용 가능한 생체인증 하드웨어가 없습니다."),
    HW_UNAVAILABLE(BiometricManager.BIOMETRIC_ERROR_HW_UNAVAILABLE, "잠시 후 시도해주세요."),
    NONE_ENROLLED(BiometricManager.BIOMETRIC_ERROR_NONE_ENROLLED, "등록된 지문이 없습니다. 설정에서 지문을 등록해주세요."),
    SECURITY(BiometricManager.BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED, "기기 보안 업데이트가 필요합니다."),
    UNKNOWN(-1, "생체 인식 메세지 코드 오류 발생");

    // 코드값에 따라 메세지를 주는 공통 함수
    companion object {
        fun getMessage(status: Int): String =
            values().firstOrNull { it.status == status }?.message ?: UNKNOWN.message
    }
}