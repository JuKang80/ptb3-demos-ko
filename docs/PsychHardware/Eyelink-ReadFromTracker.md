# Eyelink('ReadFromTracker') — 트래커 변수 값을 문자열로 읽기

> 📘 원문 번역본: [Eyelink('ReadFromTracker') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-ReadFromTracker.md)

트래커 내부 변수의 이름을 전달해 현재 설정값을 텍스트 문자열로 조회합니다.

## 자주 쓰는 예시

```matlab
[result, reply] = Eyelink('ReadFromTracker', 'screen_pixel_coords');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `variableName` | 값을 조회할 트래커 변수 이름 문자열 | 필수 |
| `result` *(반환)* | 읽기 요청 결과 상태 코드 | — |
| `reply` *(반환)* | 트래커가 응답한 변수 값 문자열 | — |

## 주의할 점

- 트래커와 연결된 상태에서 호출하며, 마지막 읽기 요청에 대한 응답 문자열이 `reply`로 반환됩니다.
- 변수 값을 변경할 때는 `Eyelink('Command')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-ReadFromTracker](https://psychtoolbox.org/docs/Eyelink-ReadFromTracker) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Command')](Eyelink-Command.md), [Eyelink('IsConnected')](Eyelink-IsConnected.md)</sub>
