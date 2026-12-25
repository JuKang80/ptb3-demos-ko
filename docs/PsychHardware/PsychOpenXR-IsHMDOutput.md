# PsychOpenXR('IsHMDOutput') — HMD 연결 출력인지 확인 (deprecated, 아무 동작 안 함)

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`isOutput = PsychOpenXR('IsHMDOutput', hmd, scanout);`

`scanout`이 장치 `hmd`가 연결된 비디오 출력을 설명하면 1(참)을 반환해요. `scanout`은 `Screen('ConfigureDisplay', 'Scanout', screenid, outputid);`가 반환하는 구조체예요. 비디오 출력들을 살펴보며 장치에 영상을 보내는 출력을 찾을 수 있어요.

Deprecated: 이 함수는 아무 동작도 하지 않아요. PsychVRHMD와의 (하위) 호환을 위해서만 존재해요.
