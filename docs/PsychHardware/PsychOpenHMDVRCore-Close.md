# PsychOpenHMDVRCore('Close') — OpenHMD 장치 연결 닫기

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-Close
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`PsychOpenHMDVRCore('Close' [, openhmdPtr]);`

OpenHMD 장치 `openhmdPtr`와의 연결을 닫아요. 그런 장치가 열려 있지 않으면 아무것도 하지 않아요.

선택 인자 `openhmdPtr`를 생략하면 열려 있는 모든 장치를 닫고 드라이버를 종료해요. 즉 `clear PsychOpenHMDVRCore`를 실행했을 때와 같은 정리를 수행해요.

같이 보기: `Open`
