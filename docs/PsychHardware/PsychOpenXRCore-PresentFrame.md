# PsychOpenXRCore('PresentFrame') — 마지막 렌더링 프레임 제시

렌더링을 마친 현재 2D 텍스처 집합을 스왑체인에 커밋해 OpenXR 컴포지터에 화면 제시를 요청합니다.

## 자주 쓰는 예시

```matlab
[tPredictedOnset, tPredictedFutureOnset] = PsychOpenXRCore('PresentFrame', openxrPtr, when);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `when` | 목표 제시 시각(`Screen('Flip', window, when)`과 동일; `0`이면 가능한 한 즉시 제시) | `0` |
| `tPredictedOnset` *(반환)* | 방금 제출한 프레임의 예측 시작 시각(`0`=제시 건너뜀, `-1`=제시 실패) | — |
| `tPredictedFutureOnset` *(반환)* | 다음 프레임의 가장 이른 예측 시작 시각 | — |

## 주의할 점

- 보통 사용자 스크립트에서 직접 호출하지 않으며 `Screen('Flip')`이 적절한 시점에 자동으로 호출합니다.
- `when`을 `0`으로 두거나 생략했을 때 즉시 제시 가능한 가장 이른 시점은 직전 `PresentFrame` 호출이 반환한 `tPredictedFutureOnset`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-PresentFrame](https://psychtoolbox.org/docs/PsychOpenXRCore-PresentFrame) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('GetNextTextureHandle')](PsychOpenXRCore-GetNextTextureHandle.md), [PsychOpenXRCore('TimingSupport')](PsychOpenXRCore-TimingSupport.md)</sub>
