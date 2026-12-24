# MeasXYZ — 색 측정기로 XYZ 삼자극값 측정

- 원문: https://psychtoolbox.org/docs/MeasXYZ
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[XYZ, qual] = MeasXYZ([meterType=1])
```

XYZ 삼자극 좌표를 측정해요. 휘도는 cd/m^2 단위예요.

## meterType

- 1: PR650 (기본값)
- 2: CVI (CVIToolbox 필요) — 아직 구현되지 않았어요.
- 3: CRS Colorimeter
- 4: PR655
- 5: PR670
- 6: PR705 — 아직 구현되지 않았어요.
- 7: CRS ColorCal2

XYZ 삼자극 좌표는 `XYZ`로, 품질 코드는 `qual`로 반환해요. qual이 0이면 정상이고, 다른 숫자면 문제가 있다는 뜻이에요. 예를 들어 -8은 "빛이 약함", 즉 PR 계열 같은 일부 장치에서 정밀도가 부족한 상태예요.

[역주] 원문의 "ie."는 i.e.의 표기예요.
