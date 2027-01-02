# MeasXYZ — 색 측정기로 XYZ 삼자극값 측정

> 📘 원문 번역본: [MeasXYZ — 원문 충실 번역](../../docs-full-ko/PsychHardware/MeasXYZ.md)

연결된 색도계·분광복사계로 디스플레이의 CIE XYZ 삼자극 좌표(휘도 단위 `cd/m^2`)를 측정합니다.

## 자주 쓰는 예시

```matlab
[XYZ, qual] = MeasXYZ(1);     % PR650으로 XYZ 측정
if qual ~= 0
    warning('측정 품질 코드 확인 필요: %d', qual);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `meterType` | 측정기 코드(`1`=PR650, `2`=CVI 미구현, `3`=CRS Colorimeter, `4`=PR655, `5`=PR670, `6`=PR705 미구현, `7`=CRS ColorCal2) | `1` (PR650) |
| `XYZ` *(반환)* | 측정된 XYZ 삼자극 좌표 벡터(휘도 단위 `cd/m^2`) | — |
| `qual` *(반환)* | 측정 품질 코드(`0`=정상, 그 외=오류·경고; 예: `-8`은 저조도로 정밀도 부족) | — |

## 주의할 점

- `meterType` `2`(CVI)와 `6`(PR705)은 아직 구현되지 않았습니다.
- `qual`이 `0`이 아닌 경우(예: 빛이 약한 `-8` 상태) 측정 정밀도가 떨어지므로 광량이나 측정기 정렬을 점검합니다.

---
<sub>출처: [psychtoolbox.org/docs/MeasXYZ](https://psychtoolbox.org/docs/MeasXYZ) · 확인: 2026-12-23 · 관련: [MeasSpd](MeasSpd.md), [ColorCal2](ColorCal2.md), [PR650Toolbox](PR650Toolbox.md), [PR655Toolbox](PR655Toolbox.md), [PR670Toolbox](PR670Toolbox.md)</sub>
