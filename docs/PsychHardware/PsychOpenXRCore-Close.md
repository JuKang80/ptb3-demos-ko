# PsychOpenXRCore('Close') — OpenXR 장치 연결 닫기

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-Close
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`PsychOpenXRCore('Close' [, openxrPtr]);`

열려 있고 활성 상태인 OpenXR 장치 `openxrPtr`의 연결을 닫아요.

선택 인자 `openxrPtr`를 생략하면 열려 있는 모든 장치를 닫아요. 마지막으로 열린 장치가 닫히면 드라이버를 종료하는데, 이는 `clear PsychOpenXRCore`를 실행한 것과 같은 정리를 수행해요.

같이 보기: Open
