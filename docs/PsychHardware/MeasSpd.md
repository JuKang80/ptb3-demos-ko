# MeasSpd — 색 측정기로 분광 전력 분포 측정

> 📘 원문 번역본: [MeasSpd — 원문 충실 번역](../../docs-full-ko/PsychHardware/MeasSpd.md)

분광복사계(spectroradiometer)에서 원시 분광 데이터를 측정하고 지정한 파장 샘플링 벡터 `S`에 맞춰 스플라인 보간해 반환합니다.

## 자주 쓰는 예시

```matlab
S = [380 5 81];                           % 380nm 시작, 5nm 간격, 81개 샘플
[spectrum, qual] = MeasSpd(S, 1, 'on');   % PR650, 디스플레이 동기화 측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `S` | 파장 샘플링 벡터 `[startWl deltaWl nWlSamples]` | `[380 5 81]` |
| `meterType` | 측정기 코드(`1`=PR650, `4`=PR655, `5`=PR670, `6`=PR705) | `1` (PR650) |
| `syncMode` | 디스플레이 동기화 여부(`'on'`=지원 시 동기화 시도, `'off'`=동기화 안 함) | `'on'` |
| `spectrum`, `qual` *(반환)* | 파장 대역당 전력(power per wavelength band) 스펙트럼 벡터 / 측정 품질 코드 | — |

## 주의할 점

- 반환값 `spectrum`은 `deltaWl` 간격이 반영된 파장 대역당 전력 단위이므로 파장 적분 시 `deltaWl`을 다시 곱하지 않습니다(`1nm` 간격일 때만 `nm`당 전력과 같습니다).
- 다른 파장 샘플링으로 다시 보간할 때는 PTB 단위 규약을 유지하는 `SplineSpd`를 사용합니다.
- 빛이 너무 약한 경우에는 오류 대신 `0`을 반환해 완만하게 처리합니다.

---
<sub>출처: [psychtoolbox.org/docs/MeasSpd](https://psychtoolbox.org/docs/MeasSpd) · 확인: 2026-12-23 · 관련: [MeasXYZ](MeasXYZ.md), [PR650Toolbox](PR650Toolbox.md), [PR655Toolbox](PR655Toolbox.md), [PR670Toolbox](PR670Toolbox.md)</sub>
