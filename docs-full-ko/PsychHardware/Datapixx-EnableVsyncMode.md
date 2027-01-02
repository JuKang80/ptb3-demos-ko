# Datapixx('EnableVsyncMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableVsyncMode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableVsyncMode') — 디지털 출력 23번 VSYNC 모드 켜기](../../docs/PsychHardware/Datapixx-EnableVsyncMode.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableVsyncMode');
```

디지털 출력 23번에서 Vsync 모드를 켭니다.

VSync 모드는 그래픽 카드의 VSYNC 신호를 디지털 출력 23번(핀 25)으로 전송합니다. 픽셀 모드(pixel mode)가 활성 상태이면 픽셀 모드가 우선권을 가집니다.

### 관련 항목 (See also)

`DisablePixelMode`, `DisableVsyncMode`
