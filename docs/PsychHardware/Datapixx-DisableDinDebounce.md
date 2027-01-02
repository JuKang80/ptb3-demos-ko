# Datapixx('DisableDinDebounce') — 디지털 입력 디바운스 끄기

> 📘 원문 번역본: [Datapixx('DisableDinDebounce') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableDinDebounce.md)

디지털 입력(DIN)에 적용된 30ms 디바운스 구간을 꺼서 병렬 포트 데이터처럼 빠르게 변하는 디지털 입력 전이를 모두 기록할 수 있게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableDinDebounce');     % 30ms 디바운스 해제(고속 DIN 전이 기록)
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableDinDebounce'`만 전달 | — |

## 주의할 점

- 물리적 푸시버튼 박스의 접점 떨림(contact bounce)을 걸러야 할 때는 반대로 `EnableDinDebounce`를 켭니다.
- 레지스터 캐시에 반영되므로 `RegWrRd`를 호출해야 하드웨어에 적용되며, 전체 예제는 `DatapixxDin*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableDinDebounce](https://psychtoolbox.org/docs/Datapixx-DisableDinDebounce) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableDinDebounce')](Datapixx-EnableDinDebounce.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
