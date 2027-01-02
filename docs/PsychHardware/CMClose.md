# CMClose — 색 측정기 연결 닫기

> 📘 원문 번역본: [CMClose — 원문 충실 번역](../../docs-full-ko/PsychHardware/CMClose.md)

`CMCheckInit`으로 열어 둔 색 측정기 인터페이스를 안전하게 종료하고 시리얼·USB 포트를 해제하는 함수입니다.

## 자주 쓰는 예시

```matlab
CMClose;     % 기본 측정기(1: PR-650) 연결 닫기
CMClose(4);  % PR-655(4) 연결 닫기
CMClose(7);  % CRS ColorCal2(7) 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `meterType` | 닫을 측정기 번호 (`1`=PR650, `2`=CVI, `3`=CRS Colorimeter, `4`=PR655, `5`=PR670, `6`=PR705, `7`=CRS ColorCal2) | `1` (PR650) |

## 주의할 점

- `meterType` 번호 체계는 `CMCheckInit`과 동일하므로, 초기화할 때 지정한 번호와 같은 값으로 닫아야 합니다.
- 측정 스크립트가 오류로 중단될 때도 포트가 잠기지 않도록 `try ... catch` 또는 `onCleanup` 블록 안에서 `CMClose`를 호출하는 편이 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/CMClose](https://psychtoolbox.org/docs/CMClose) · 확인: 2026-12-23 · 관련: [CMCheckInit](CMCheckInit.md), [MeasSpd](MeasSpd.md), [MeasXYZ](MeasXYZ.md), [ColorCal2](ColorCal2.md)</sub>
