# BitsPlusCSFDemo — 고비트 깊이 대비 민감도(CSF) 비교 데모

> 📘 원문 번역본: [BitsPlusCSFDemo — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsPlusCSFDemo.md)

표준 8 bpc 출력과 10~16 bpc 고비트 깊이 출력 모드(Mono++, DataPixx M16, 네이티브 10/16 bpc 등)의 대비 해상도 차이를 Campbell-Robson CSF 차트나 선형 그라디언트로 비교하는 데모 함수입니다.

## 자주 쓰는 예시

```matlab
BitsPlusCSFDemo;                     % 기본 8비트 모드, 감마 2.2, CSF 차트 표시
BitsPlusCSFDemo([], 2.2, 3, 0);      % Bits++ Mono++ 모드(3)로 CSF 차트 표시
BitsPlusCSFDemo([], 2.2, 1, 1);      % 네이티브 10 bpc 모드(1)로 선형 그라디언트 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenid` | 출력할 디스플레이 화면 번호 | `max` (보조 화면) |
| `gamma` | 초기 감마 보정 값(`out = in^(1/gamma)`) | `2.2` |
| `method` | 출력 모드 (`0`=8 bpc, `1`=네이티브 10 bpc, `2`=PseudoGray/Bitstealing, `3`=Bits++ Mono++, `4`=VideoSwitcher, `5`=DataPixx M16, `6`=Linux AMD ~11 bpc, `7`=AMD 최대 16 bpc, `8`=16 bpc float) | `0` |
| `charttype` | 자극 유형 (`0`=Campbell-Robson CSF 차트, `1`=선형 강도 그라디언트) | `0` |

## 주의할 점

- 실행 중 `Space` 키로 고비트 깊이 모드와 8 bpc 모드를 즉시 전환하며 차이를 비교할 수 있고, 좌·우 방향키로 감마 보정 값을 조절하며, `ESC` 키로 종료합니다.
- `method`에 선택한 하드웨어 또는 네이티브 고비트 깊이 프레임버퍼를 현재 GPU·OS·모니터가 지원해야 정상 출력됩니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusCSFDemo](https://psychtoolbox.org/docs/BitsPlusCSFDemo) · 확인: 2026-12-24 · 관련: [BitsPlusIdentityClutTest](BitsPlusIdentityClutTest.md), [BitsPlusImagingPipelineTest](BitsPlusImagingPipelineTest.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
