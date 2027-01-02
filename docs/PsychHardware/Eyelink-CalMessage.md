# Eyelink('CalMessage') — 보정·검증 결과 메시지 조회

> 📘 원문 번역본: [Eyelink('CalMessage') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-CalMessage.md)

마지막 보정(calibration), 검증(validation), 또는 드리프트 보정 결과에 첨부된 텍스트 메시지를 반환합니다.

## 자주 쓰는 예시

```matlab
[result, messageString] = Eyelink('CalMessage');
disp(messageString);   % 보정 오류 또는 정확도 통계 메시지 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 메시지 조회 상태 코드 | — |
| `messageString` *(반환)* | 마지막 보정·검증·드리프트 보정의 오류나 통계 요약 문자열 | — |

## 주의할 점

- `Eyelink('CalResult')`로 보정 완료를 확인한 직후 호출하면 검증 오차 통계나 실패 원인 메시지를 기록·표시할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-CalMessage](https://psychtoolbox.org/docs/Eyelink-CalMessage) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('CalResult')](Eyelink-CalResult.md), [Eyelink('DriftCorrStart')](Eyelink-DriftCorrStart.md)</sub>
