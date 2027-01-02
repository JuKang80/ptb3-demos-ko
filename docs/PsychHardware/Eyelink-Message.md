# Eyelink('Message') — EDF 파일에 이벤트 메시지 기록

> 📘 원문 번역본: [Eyelink('Message') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-Message.md)

`printf()` 형식 문자열로 EyeLink 링크 메시지를 전송해 EDF 데이터 파일에 타임스탬프가 찍힌 이벤트 마커를 남깁니다.

## 자주 쓰는 예시

```matlab
Eyelink('Message', 'TRIALID %d', trialIndex);
Eyelink('Message', 'STIM_ONSET %s', 'target');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `formatstring` | `printf()` 스타일의 이벤트 메시지 서식 문자열 | 필수 |
| `...` | 서식 문자열에 대입할 추가 인자(문자 `char`와 정수 `int`만 허용) | 없음 |
| `status` *(반환)* | 메시지 전송 오류 코드(선택 반환값) | — |

## 주의할 점

- 서식 인자로는 문자(chars)와 정수(ints)만 허용되므로, 실수(float)를 기록해야 할 때는 `sprintf`로 먼저 문자열을 만들어 전달합니다.
- 트래커 설정을 바꾸는 제어 명령에는 `Eyelink('Command')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-Message](https://psychtoolbox.org/docs/Eyelink-Message) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Command')](Eyelink-Command.md), [Eyelink('OpenFile')](Eyelink-OpenFile.md)</sub>
