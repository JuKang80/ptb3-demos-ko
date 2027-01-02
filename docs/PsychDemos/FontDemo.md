# FontDemo — OS별 사용 가능한 폰트 자동 탐색·설정 데모

> 📘 원문 번역본: [FontDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/FontDemo.md)

컴퓨터와 운영체제마다 설치된 폰트가 다른 환경에서 원하는 폰트 목록을 순서대로 시도해 사용 가능한 폰트를 확보하는 방법을 보여 줍니다.

## 자주 쓰는 예시

```matlab
FontDemo;  % Arial, Geneva, Helvetica 등 후보 폰트를 순서대로 설정·검증
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 함수 | — |

## 주의할 점

- 셀 배열 후보 목록(`{'Arial', ...}`)을 순회할 때 `Screen('TextFont', window, char(font))`처럼 `char`로 문자열 변환해 넘겨야 합니다.
- Linux 등 일부 OS는 폰트 설정을 지연 평가하므로, `Screen('TextFont', window)`로 적용 결과를 확인하기 전에 공백 문자 더미 `Screen('DrawText', ...)`를 한 번 호출합니다.
- 후보 목록의 폰트가 하나도 없으면 오류를 발생시키고 창과 환경 설정을 복구합니다. 파일 위치는 `Psychtoolbox/PsychDemos/FontDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FontDemo](https://psychtoolbox.org/docs/FontDemo) · 확인: 2026-12-26 · 관련: [TextFont](../Screen/TextFont.md), [DrawText](../Screen/DrawText.md), [DrawSomeTextDemo](DrawSomeTextDemo.md)</sub>
