# Datapixx('DisablePixelMode') — 디지털 출력 픽셀 모드 끄기

> 📘 원문 번역본: [Datapixx('DisablePixelMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePixelMode.md)

화면 왼쪽 위 픽셀 값으로 디지털 출력을 제어하는 픽셀 모드를 끄고, 디지털 출력(DOUT)을 일반 동작으로 되돌리는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePixelMode');       % 픽셀 모드 해제 후 일반 DOUT 동작 복원
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePixelMode'`만 전달 | — |

## 주의할 점

- VIEWPixx/EEG 픽셀 트리거 모드를 사용한 뒤 일반 `SetDoutValues`나 DOUT 스케줄 제어로 돌아갈 때 호출합니다.
- 변경 사항을 적용하려면 `RegWrRd`(또는 `RegWr`)를 함께 호출해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePixelMode](https://psychtoolbox.org/docs/Datapixx-DisablePixelMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePixelMode')](Datapixx-EnablePixelMode.md), [Datapixx('DisableVsyncMode')](Datapixx-DisableVsyncMode.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
