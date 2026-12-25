# PsychOculusVRCore('SetLowPersistence') — 저잔상 모드 켜기·끄기

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-SetLowPersistence
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`oldPersistence = PsychOculusVRCore('SetLowPersistence', oculusPtr [, lowPersistence]);`

Oculus 장치 `oculusPtr`의 디스플레이 패널에서 저잔상(low persistence) 모드를 켜거나 꺼요.

`lowPersistence`는 1이면 저잔상을 켜고, 0이면 꺼요.

저잔상 모드에서는 픽셀이 비디오 주사 지속 시간의 일부 동안만 켜져서, 부드러운 추적 안구 운동이나 그 밖의 셔터 효과로 인한 모션 블러가 줄어요. 다만 디스플레이 밝기는 낮아지고, 깜빡임에 민감한 사람은 깜빡임을 더 느낄 수 있어요.

이전 `oldPersistence` 설정을 반환해요.
