# Datapixx('DisableVsyncMode') — 디지털 출력 Vsync 모드 끄기

> 📘 원문 번역본: [Datapixx('DisableVsyncMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableVsyncMode.md)

디지털 출력의 Vsync 동기화 모드를 끄고 디지털 출력(DOUT)을 일반 동작 상태로 되돌리는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableVsyncMode');       % Vsync 모드 해제 후 일반 DOUT 동작 복원
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableVsyncMode'`만 전달 | — |

## 주의할 점

- Vsync 기반 디지털 트리거 출력을 종료하고 일반 DOUT 제어나 픽셀 모드로 전환하기 전에 호출합니다.
- 변경 사항은 `RegWrRd`를 호출해야 하드웨어에 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableVsyncMode](https://psychtoolbox.org/docs/Datapixx-DisableVsyncMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVsyncMode')](Datapixx-EnableVsyncMode.md), [Datapixx('EnablePixelMode')](Datapixx-EnablePixelMode.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
