# PsychPortAudio('Verbosity') — 메시지 출력 수준 설정·조회

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-Verbosity
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
oldlevel = PsychPortAudio('Verbosity' [,level]);
```

오류·경고·상태 메시지의 출력 수준(verbosity)을 설정해요. `level`은 선택적인 새 수준이고, `oldlevel`은 이전 수준이에요.

지원하는 수준은 이래요.

- 0: 아무것도 출력하지 않음
- 1: 오류 출력
- 2: 경고도 출력
- 3: 일부 정보도 출력
- 4: 더 유용한 정보 출력(기본값)
- 5 초과: 매우 자세히 출력(주로 드라이버 자체 디버깅용)

수준 5 자체가 무엇을 출력하는지는 원문에 따로 적혀 있지 않아요(미확인).

## 같이 보기
Open, GetDeviceSettings

> [역주] 같이 보기의 GetDeviceSettings 링크는 2026-12-23 확인 시점에 공식 사이트에서 404로 열리지 않았어요.
