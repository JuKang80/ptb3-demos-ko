# GetCharTest — GetChar 문자 입력 기능 테스트

> 📘 원문 번역본: [GetCharTest — 원문 충실 번역](../../docs-full-ko/PsychTests/GetCharTest.md)

`GetChar` 문자 입력 함수와 관련 문자 이벤트 함수(`CharAvail`, `ListenChar`, `FlushEvents`)의 정상 동작과 실패 가능 구간을 점검하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
GetCharTest;     % 첫 하위 테스트부터 전체 실행
GetCharTest(2);  % macOS 등 하위 테스트가 나뉜 플랫폼에서 2번 하위 테스트부터 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `startAt` | 하위 테스트로 나뉜 플랫폼(macOS 등)에서 시작할 하위 테스트 번호 | 첫 하위 테스트부터 실행 (허용 범위를 벗어나면 무시) |

## 주의할 점

- `GetChar`가 실패하기 쉬운 조건을 중심으로 점검하며, `CharAvail`, `ListenChar`, `FlushEvents` 같은 문자 이벤트 함수도 함께 검증합니다.
- 하위 테스트 구분이 없는 플랫폼이거나 `startAt`가 허용 범위를 벗어나면 해당 인자를 무시하고 첫 테스트부터 실행합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/GetCharTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GetCharTest](https://psychtoolbox.org/docs/GetCharTest) · 확인: 2026-12-25 · 관련: [GetChar](../PsychBasic/GetChar.md), [CharAvail](../PsychBasic/CharAvail.md), [ListenChar](../PsychBasic/ListenChar.md), [FlushEvents](../PsychBasic/FlushEvents.md)</sub>
