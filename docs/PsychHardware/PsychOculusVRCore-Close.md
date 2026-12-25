# PsychOculusVRCore('Close') — Oculus VR HMD 연결 닫기

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-Close
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`PsychOculusVRCore('Close' [, oculusPtr]);`

Oculus Rift 장치 `oculusPtr`과의 연결을 닫아요. 열려 있는 그런 장치가 없으면 아무것도 하지 않아요.

선택 인자 `oculusPtr`을 생략하면 열려 있는 장치를 전부 닫고 드라이버를 종료해요. 즉 `clear PsychOculusVRCore`를 실행했을 때와 같은 정리를 수행해요.

[역주] 원문은 "ie."라고 적혀 있어요. "i.e."의 표기예요.

같이 보기: Open
