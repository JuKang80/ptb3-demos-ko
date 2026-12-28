# Priority — 스크립트 실행 우선순위 조회·설정

> 📘 원문 번역본: [Priority — 원문 충실 번역](../../docs-full-ko/PsychBasic/Priority.md)

현재 실행 우선순위를 조회하거나 `newPriority`로 변경하고 이전 우선순위(`oldPriority`)를 반환합니다. `0`보다 큰 값을 지정하면 실시간 스케줄링으로 전환해 다른 앱이나 시스템 프로세스의 타이밍 간섭을 줄입니다.

## 자주 쓰는 예시

```matlab
maxPriority = MaxPriority(window);
oldPriority = Priority(maxPriority);            % 실시간 우선순위 활성화
% 정밀 타이밍이 필요한 자극 제시 루프 실행
Priority(oldPriority);                          % 종료 시 원래 우선순위(보통 0)로 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `newPriority` | 설정할 우선순위 단계 (`0`: 일반 비실시간 모드, `> 0`: 실시간 모드; Windows `0`~`2`, Linux `0`~`99`, macOS는 프레임 주기당 보장 CPU 비율 `priority/10 * framePeriod`) | 변경 없이 현재 우선순위 반환 |

## 주의할 점

- **macOS(OS X)**: `WaitSecs`나 `Screen('Flip')`으로 CPU 시간을 양보하지 않고 과다 점유하면 커널이 우선순위를 `0`으로 강등합니다. 비디오 모드(주사율) 변경은 반드시 우선순위를 올리기 **전**에 마칩니다.
- **Windows·Linux**: Windows의 `2`(실시간)는 키보드 입력과 `Ctrl-Alt-Delete`를 차단할 수 있어 일반적으로 `1` 이하를 권장합니다. Linux는 사전에 `PsychLinuxConfiguration`을 1회 실행해야 하며 보통 `1`이면 충분합니다(구형 단일 코어에서 중단 불가능한 무한 루프 실행 시 시스템 정지 위험).
- **외부 장치 연동 주의**: 아이트래커(EyeLink 등)·EEG/fMRI 트리거 박스·시리얼(`IOPort`)/USB 장치·저지연 오디오 드라이버와 함께 쓸 때 우선순위를 높이면 드라이버 스레드나 I/O 응답과 충돌할 수 있습니다. 본 실험 전에 실제 장비·OS 조합에서 타이밍 지터와 통신 안정성을 반드시 점검하고, 정상 종료와 `try-catch` 복구 경로에서 `Priority(0)`으로 원복합니다.

---
<sub>출처: [psychtoolbox.org/docs/Priority](https://psychtoolbox.org/docs/Priority) · 확인: 2026-12-22 · 관련: [MaxPriority](MaxPriority.md), [Rush](Rush.md), [WaitSecs](WaitSecs.md), [Flip](../Screen/Flip.md), [MachAbsoluteTimeClockFrequency](MachAbsoluteTimeClockFrequency.md)</sub>
