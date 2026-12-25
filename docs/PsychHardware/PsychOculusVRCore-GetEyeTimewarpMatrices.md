# PsychOculusVRCore('GetEyeTimewarpMatrices') — 타임워프 회전 행렬

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetEyeTimewarpMatrices
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[eyeRotStartMatrix, eyeRotEndMatrix] = PsychOculusVRCore('GetEyeTimewarpMatrices', oculusPtr, eye [, waitForTimewarpPoint=0]);`

Oculus 장치 `oculusPtr`에서 타임워프된 왜곡 보정(timewarped undistortion)에 쓸 눈 워프 회전 행렬을 반환해요.

- `eye` — 데이터를 제공할 눈으로, 0은 왼쪽, 1은 오른쪽이에요.
- `waitForTimewarpPoint` — 1로 설정하면 다음 타임워프 지점에 도달할 때까지 호출 스레드 실행을 멈춰요. 기본값은 0이에요.

반환값은 해당 눈의 4x4 `eyeRotStartMatrix`와 `eyeRotEndMatrix`예요.
