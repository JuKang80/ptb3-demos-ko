# CRS — Cambridge Research Systems 시각 연구 하드웨어 항목

`PsychHardware`에서 `ColorCal2`(CRS ColorCal-II 색도계), `OptiCAL`(CRS OptiCAL 휘도계), `Bits++`/`Bits#` 시리즈 등 Cambridge Research Systems(CRS) 장비를 가리키는 제조사 항목입니다.

## 자주 쓰는 예시

```matlab
CMCheckInit(7);                     % CRS ColorCal2 색도계 초기화
xyz = MeasXYZ(7);                   % XYZ 색도·휘도 측정
CMClose(7);                         % 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(별도 함수 아님)* | CRS 장비별 전용 함수(`ColorCal2`, `OptiCAL`, `BitsPlusPlus`, `CMCheckInit`)를 통해 제어 | — |

## 주의할 점

- CRS 장비 종류에 따라 제어 경로가 다릅니다: ColorCal-II는 `ColorCal2` 또는 `CMCheckInit(7)`, OptiCAL 휘도계는 `OptiCAL`, Bits+/Bits# 디스플레이 장치는 `PsychImaging`의 `BitsPlusPlus` 파이프라인을 사용합니다.
- 색도계·휘도계와 Bits# 시리얼 포트를 함께 쓸 때는 장치별 포트 충돌이 없도록 연결 포트 이름을 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [ColorCal2](ColorCal2.md), [OptiCAL](OptiCAL.md), [CMCheckInit](CMCheckInit.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
