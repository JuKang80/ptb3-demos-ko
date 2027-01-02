# OMLBasicTest — OpenML 타임스탬핑 기본 정확성 테스트

> 📘 원문 번역본: [OMLBasicTest — 원문 충실 번역](../../docs-full-ko/PsychTests/OMLBasicTest.md)

300회의 연속 `Screen('Flip')`을 수행하며 `OML_sync_control` Flip 완료 시각, 스왑 직후 `GetSecs` 시각, 마지막 VBL 시각을 비교해 OpenML 타임스탬핑의 기본 정확성을 점검하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
OMLBasicTest;                              % 최대 번호 화면에서 기본 OpenML 타임스탬프 검증
OMLBasicTest(max(Screen('Screens')), 10);  % 10초 동안 VBL 카운트·타임스탬프 조회 스트레스 테스트 추가
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenid` | 테스트를 실행할 디스플레이 화면 번호 | 가장 큰 번호의 화면 |
| `querystresstest` | `0`보다 크면 해당 시간(초) 동안 VBL 카운트 및 타임스탬프 조회 스트레스 테스트를 수행해 이상 여부 보고 | `0` (스트레스 테스트 생략) |

## 주의할 점

- OpenML 타임스탬핑이 정상이라면 VBL 시각과 Flip 완료 시각이 일치하고, `GetSecs` 시각은 시스템 스케줄링 잡음·부하만큼만 아주 미세하게 늦게 기록됩니다. 소수 이상치를 제외하고도 세 시각이 어긋나면 OpenML 타임스탬핑 결함을 의심해야 합니다.
- 내부적으로 `Screen('Preference', 'VBLTimestampingmode', 4)`를 설정해 OpenML 타임스탬핑 경로를 직접 검증합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/OMLBasicTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/OMLBasicTest](https://psychtoolbox.org/docs/OMLBasicTest) · 확인: 2026-12-25 · 관련: [Flip](../Screen/Flip.md), [GetSecs](../PsychBasic/GetSecs.md), [VBLSyncTest](VBLSyncTest.md), [BeampositionTest](BeampositionTest.md)</sub>
