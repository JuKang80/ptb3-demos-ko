# Datapixx('RegWr') — 레지스터 캐시 변경을 장치에 즉시 쓰기

> 📘 원문 번역본: [Datapixx('RegWr') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-RegWr.md)

호스트 로컬 레지스터 캐시에 쌓인 `Set*`·`Enable*`·`Disable*` 변경 사항을 USB로 Datapixx 장치에 즉시 전송해 반영하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDoutValues', 255);  % 로컬 레지스터 캐시에 출력값 기록
Datapixx('RegWr');               % 캐시 변경을 장치에 즉시 쓰기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'RegWr'`만 전달 | — |

## 주의할 점

- 모든 `Set*` 명령은 호스트의 로컬 캐시에만 빠르게 기록되므로 `RegWr` 계열 명령을 호출해야 실제 하드웨어에 적용됩니다.
- 변경을 쓴 뒤 장치의 최신 상태(`Get*`용)까지 함께 읽어오려면 `RegWrRd`를, 비디오·픽셀 동기화에 맞추려면 `RegWrVideoSync`·`RegWrPixelSync`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-RegWr](https://psychtoolbox.org/docs/Datapixx-RegWr) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md), [Datapixx('RegWrVideoSync')](Datapixx-RegWrVideoSync.md), [Datapixx('RegWrPixelSync')](Datapixx-RegWrPixelSync.md)</sub>
