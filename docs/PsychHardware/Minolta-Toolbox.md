# Minolta Toolbox — Minolta LS-110 휘도계 데이터 읽기

Minolta LS-110 휘도계(luminance meter)에서 휘도 데이터를 읽고 간단한 LUT 생성 프로그램을 제공하는 외부 M 파일·샘플 코드 모음입니다.

## 자주 쓰는 예시

```matlab
help PsychHardware    % PsychHardware 내 Minolta Toolbox 안내 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(외부 툴박스 안내)* | Minolta LS-110 휘도 측정용 M 파일, 샘플 코드, 간단한 LUT 생성 도구로 구성 | — |

## 주의할 점

- Psychtoolbox에 기본 내장된 함수가 아니라 별도 배포되는 서드파티 M 파일 모음입니다.
- 내장 색 측정기가 필요하면 `MeasXYZ`·`MeasSpd`가 지원하는 PR650/655/670 또는 ColorCal2 계열 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-25 · 관련: [Minolta LS-110](Minolta-LS-110.md), [MeasXYZ](MeasXYZ.md), [PsychHardware](PsychHardware.md)</sub>
