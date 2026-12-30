# MaxPriority — 지정 함수와 호환되는 최대 우선순위 조회

> 📘 원문 번역본: [MaxPriority — 원문 충실 번역](../../docs-full-ko/PsychBasic/MaxPriority.md)

함께 사용할 함수 이름 목록을 받아 현재 시스템에서 해당 함수들이 정상 동작할 수 있는 최대 `priorityLevel`을 반환합니다. OS별 상수를 직접 적는 대신 `Priority`에 넘길 안전한 우선순위를 구할 때 사용합니다.

## 자주 쓰는 예시

```matlab
maxPriority = MaxPriority(window, 'GetSecs', 'WaitSecs', 'KbCheck');
oldPriority = Priority(maxPriority);            % 조회한 최대 우선순위 적용
Priority(oldPriority);                          % 실험 종료 시 원래 우선순위로 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 대상 온스크린 창 핸들 또는 화면 번호 | 선택 |
| `functionNames...` | 함께 실행할 함수 이름 문자열 목록 (순서 무관, 대소문자 무시: `'GetSecs'`, `'WaitSecs'`, `'KbCheck'`, `'KbWait'`, `'CharAvail'`, `'GetChar'`, `'GetMouse'`, `'GetClicks'`, `'GetTicks'`, `'SND'` 등) | 선택 |

## 주의할 점

- **운영체제별 반환값**: macOS(OS X)는 모든 단계가 안전해 항상 최고 단계 `9`를, Linux는 최대 `99`까지 가능하지만 권장 최소 실시간 단계인 `1`을 항상 반환합니다. Windows는 `0`·`1`·`2`를 반환하며, `1` 초과는 핵심 시스템 프로세스 실행을 방해해 안정성이 크게 떨어지므로 비권장합니다.
- **외부 장치 연동 주의**: 아이트래커·EEG/fMRI 트리거·시리얼(`IOPort`)/USB 장치·오디오 드라이버 등 외부 하드웨어와 병행할 때 `MaxPriority` 값을 그대로 적용하면 드라이버 I/O와 충돌하거나 OS별로 불안정할 수 있습니다. 실제 실험 장비에서 사전 테스트 후 우선순위를 확정하고, 정상 종료와 오류 복구 경로에서 반드시 `Priority(0)`으로 복원합니다.
- 인자 목록에 남아 있는 `WaitBlanking`·`SetClut`·`Rush` 등은 구버전(PTB-2/OS 9) 호환 유산이며, 현재 PTB-3에서는 `Rush` 대신 `Priority`와 `Screen('Flip')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/MaxPriority](https://psychtoolbox.org/docs/MaxPriority) · 확인: 2026-12-26 · 관련: [Priority](Priority.md), [Rush](Rush.md), [GetSecs](GetSecs.md), [WaitSecs](WaitSecs.md), [KbCheck](KbCheck.md)</sub>
