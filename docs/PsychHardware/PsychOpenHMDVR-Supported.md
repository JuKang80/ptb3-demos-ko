# PsychOpenHMDVRCore('Supported') — 드라이버 동작 여부

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`isSupported = PsychOpenHMDVRCore('Supported');`

OpenHMD 드라이버가 동작하면 1, 아니면 0을 반환해요. OpenHMD 런타임 라이브러리가 성공적으로 초기화되면 동작하는 상태예요. 필요한 런타임 라이브러리가 제대로 설치되지 않았으면 0을 반환해요.

[역주] PsychOpenHMDVR 메인 페이지에 실린 하위 명령인데 호출 구문은 `PsychOpenHMDVRCore`로 적혀 있어요. `PsychOpenHMDVR('Supported')` 형태가 되는지는 미확인이에요.
