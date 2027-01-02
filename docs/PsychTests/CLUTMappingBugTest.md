# CLUTMappingBugTest — 소프트웨어 CLUT 매핑 회귀 테스트

> 📘 원문 번역본: [CLUTMappingBugTest — 원문 충실 번역](../../docs-full-ko/PsychTests/CLUTMappingBugTest.md)

부동소수점 색상을 소프트웨어 CLUT 인덱스로 변환할 때 반올림 오류로 잘못된 항목이 선택되던 2017년 5월 PTB 릴리스 버그가 수정되었는지 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
CLUTMappingBugTest;        % 기본 길이 256과 2048로 순차 테스트
CLUTMappingBugTest(4096);  % 지정한 CLUT 길이로 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `CLUTMapLength` | 테스트할 소프트웨어 CLUT 길이(일반적으로 `256`~`2048`, 최신 GPU에서 최대 `8192`~`16384`) | `[256, 2048]` 순차 실행 |

## 주의할 점

- 회색 램프 CLUT 중 두 항목(`screenEntry`, `rectEntry`)만 초록색으로 설정한 뒤 배경과 사각형을 각 항목으로 채워 확인합니다. 정상이면 화면 전체와 사각형이 모두 같은 초록색으로 보입니다.
- 인덱스가 한 칸만 어긋나도 회색으로 즉시 드러납니다. 파일 위치는 `Psychtoolbox/PsychTests/CLUTMappingBugTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/CLUTMappingBugTest](https://psychtoolbox.org/docs/CLUTMappingBugTest) · 확인: 2026-12-25 · 관련: [Color3DLUTTest](Color3DLUTTest.md), [FillRect](../Screen/FillRect.md), [LoadNormalizedGammaTable](../Screen/LoadNormalizedGammaTable.md)</sub>
