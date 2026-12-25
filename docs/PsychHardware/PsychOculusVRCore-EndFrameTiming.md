# PsychOculusVRCore('EndFrameTiming') — 렌더·제시 사이클 종료 표시

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-EndFrameTiming
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`PsychOculusVRCore('EndFrameTiming', oculusPtr);`

Oculus 장치 `oculusPtr`에서 머리 추적 3D 렌더·제시 사이클이 새로 끝났음을 표시해요.

보통 이 함수를 직접 호출하지는 않고, Screen('Flip')이 적절한 순간에 자동으로 호출해 줘요.

같이 보기: StartRender
