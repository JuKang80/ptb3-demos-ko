# PsychPortAudio('Verbosity') — 메시지 출력 수준 설정·조회

> 📘 원문 번역본: [PsychPortAudio('Verbosity') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-Verbosity.md)

`PsychPortAudio`가 명령 창에 출력하는 오류·경고·상태 메시지의 상세 수준을 `level`로 설정하고 이전 수준 `oldLevel`을 반환합니다.

## 자주 쓰는 예시

```matlab
oldLevel = PsychPortAudio('Verbosity', 2);  % 오류와 경고만 출력하도록 설정
currentLevel = PsychPortAudio('Verbosity'); % 현재 출력 수준 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `level` | 출력 수준 (`0`: 출력 없음, `1`: 오류, `2`: 경고 포함, `3`: 일부 정보 포함, `4`: 유용한 정보 포함, `5` 초과: 드라이버 디버깅용 상세 출력) | 현재 수준만 조회 (기본 `4`) |

## 주의할 점

- 실험 중 불필요한 콘솔 출력을 줄이려면 `1`이나 `2`로 낮추고, 드라이버 내부 문제를 진단할 때만 `5` 초과 값을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-Verbosity](https://psychtoolbox.org/docs/PsychPortAudio-Verbosity) · 확인: 2026-12-23 · 관련: [Open](PsychPortAudio-Open.md), [GetDeviceSettings](PsychPortAudio-GetDeviceSettings.md)</sub>
