package com.example.otpapp

import android.widget.Toast
import androidx.biometric.BiometricManager
import com.example.otpapp.contant.BiometricMessage
import com.example.otpapp.helper.BiometricHelper
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterFragment
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    // 생체인증 비즈니스 로직 객체
    private val biometricHelper by lazy {
        BiometricHelper(this)
    }

    // 안드로이드 시스템 토스트 호츨
    fun toast(message: String) = Toast.makeText(this, message, Toast.LENGTH_SHORT).show()

    // 현재 생체 인식 환경 체크 함수
    private fun checkBiometricEnvironment(value: Int): Boolean {
        if (value == BiometricManager.BIOMETRIC_SUCCESS) return true
        toast(BiometricMessage.getMessage(value))
        return false
    }


    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "kotlin"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "biometric_auth" -> {
                    // 만약 지문 인식 환경이 안되어 있으면 리턴
                    val check = checkBiometricEnvironment(biometricHelper.checkDeviceBio())
                    if (!check) result.success(null)


                }
            }
        }
    }
}
