# PsychOpenXRCore('TimingSupport') — 정밀 타이밍·타임스탬핑 지원 수준 반환

OpenXR 장치나 런타임이 제공하는 시각 자극 onset 타이밍 및 타임스탬핑 지원 수준을 비트마스크로 반환합니다.

## 자주 쓰는 예시

```matlab
timingSupport = PsychOpenXRCore('TimingSupport', openxrPtr);
runtimeSupport = PsychOpenXRCore('TimingSupport');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 런타임 전반의 기본 역량 평가 반환 |
| `timingSupport` *(반환)* | 타이밍 지원 플래그(`0`=미지원·멀티스레딩 필요, `1`=더 정확한 타이밍·타임스탬핑 가능하나 성능 저하 등 단점 수반 가능) | — |

## 주의할 점

- 표준 OpenXR-1 런타임은 대부분 신뢰할 수 있는 onset 타임스탬핑·타이밍을 지원하지 않아 `0`을 반환하며, 기본 타이밍을 위해 멀티스레딩 우회가 필요하고 신뢰도도 제한적입니다.
- 오픈소스 Monado 런타임(특히 Linux+Monado 맞춤 버전)은 더 정밀한 시작 시점 타이밍이나 타임스탬핑을 지원해 0이 아닌 플래그를 반환할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-TimingSupport](https://psychtoolbox.org/docs/PsychOpenXRCore-TimingSupport) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('PresentFrame')](PsychOpenXRCore-PresentFrame.md), [PsychOpenXRCore('PresenterThreadEnable')](PsychOpenXRCore-PresenterThreadEnable.md)</sub>
