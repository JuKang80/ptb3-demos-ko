# PsychOculusVRCore('GetHSWState') — 건강·안전 경고 팝업 표시 여부

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetHSWState
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`showHSW = PsychOculusVRCore('GetHSWState', oculusPtr [, dismiss]);`

Oculus 장치 `oculusPtr`에 건강·안전 경고 팝업을 표시해야 하는지 반환해요.

`showHSW`는 지금 팝업을 표시해야 하면 1, 그렇지 않으면 0이에요.

선택 인자 `dismiss`를 1로 설정하면 사용자가 건강·안전 경고 팝업을 닫았다고 런타임에 알릴 수 있어요.

이 경고 표시는 Oculus VR 라이선스 약관에서 의무로 정해져 있어요.
