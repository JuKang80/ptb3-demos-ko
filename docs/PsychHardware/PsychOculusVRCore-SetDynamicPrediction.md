# PsychOculusVRCore('SetDynamicPrediction') — 동적 예측 모드 켜기·끄기

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-SetDynamicPrediction
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`oldDynamicPrediction = PsychOculusVRCore('SetDynamicPrediction', oculusPtr [, dynamicPrediction]);`

Oculus 장치 `oculusPtr`에서 동적 예측(dynamic prediction) 모드를 켜거나 꺼요.

`dynamicPrediction`은 1이면 동적 예측을 켜고, 0이면 꺼요.

이전 동적 예측 설정을 반환해요.

[역주] 원문 마지막 문장은 `'dynamic prediction '`처럼 닫는 따옴표 앞에 공백이 있어요.
