# Datapixx('DisableDoutButtonSchedules') — 버튼 연동 디지털 출력 스케줄 끄기

> 📘 원문 번역본: [Datapixx('DisableDoutButtonSchedules') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableDoutButtonSchedules.md)

`EnableDoutButtonSchedules`로 활성화한 버튼 입력 연동 디지털 출력(DOUT) 스케줄 기능을 끄는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableDoutButtonSchedules');  % 버튼 연동 DOUT 스케줄 비활성화
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableDoutButtonSchedules'`만 전달 | — |

## 주의할 점

- 설정 변경은 호스트 레지스터 캐시에 먼저 기록되므로 `RegWrRd`를 호출해야 장치에 반영됩니다.
- 현재 DOUT 스케줄 상태는 `GetDoutStatus`로 확인할 수 있으며, DIN/DOUT 관련 예제는 `DatapixxDin*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableDoutButtonSchedules](https://psychtoolbox.org/docs/Datapixx-DisableDoutButtonSchedules) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableDoutButtonSchedules')](Datapixx-EnableDoutButtonSchedules.md), [Datapixx('GetDoutStatus')](Datapixx-GetDoutStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
