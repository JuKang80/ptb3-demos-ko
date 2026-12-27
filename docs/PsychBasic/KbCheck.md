# KbCheck — 현재 눌린 키보드 상태 즉시 확인

> 📘 원문 번역본: [KbCheck — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbCheck.md)

호출 시점에 눌려 있는 키가 있는지 여부, 조회 시각, 각 키의 눌림 상태 벡터를 즉시 반환합니다.

## 자주 쓰는 예시

```matlab
escKey = KbName('ESCAPE');                      % 종료용 키 코드 조회
[keyIsDown, keyTime, keyCode, deltaSecs] = KbCheck;
if keyIsDown && keyCode(escKey)
    reactionTime = keyTime - stimOnsetTime;     % 자극 시작 기준 반응시간 계산
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 조회할 키보드 장치 번호 (`-1`: 모든 키보드 합산, `-2`: 키패드, `-3`: 키보드+키패드 합산; Linux·macOS 전용) | 기본 키보드 장치 |

반환값 `[keyIsDown, secs, keyCode, deltaSecs]`:
- `keyIsDown`: 수정 키(Shift·Control·Caps Lock 등)를 포함해 아무 키나 눌려 있으면 `1`, 아니면 `0`입니다.
- `secs` · `deltaSecs`: `GetSecs` 기준 상태 확인 시각과 직전 조회와의 시간 간격입니다.
- `keyCode`: 256원소 논리 배열이며, 눌린 키 번호는 `find(keyCode)`로, 키 이름은 `KbName`으로 변환합니다.

## 주의할 점

- **반응시간 불확실성과 누락 주의**: 실제 누름 시점은 직전 조회와 이번 조회 사이이므로 반응시간 정밀도는 `deltaSecs`보다 높을 수 없으며, 일반 키보드 하드웨어 지연(최대 50ms)이 더해집니다. 짧게 눌렀다 뗀 키는 조회 사이에 놓칠 수 있으므로 누락 없는 수집에는 `KbQueue*` 계열을 사용합니다.
- **명령창 입력 차단 및 Stuck Key**: 참가자 입력이 MATLAB 명령창으로 새지 않게 시작 시 `ListenChar(2)`, 종료 시 `ListenChar(0)`을 호출합니다(비정상 종료 시 `Ctrl+C`로 복구). 노트북 특수 키가 항상 눌린 것으로 보고되면 `DisableKeysForKbCheck`로 해당 키를 제외합니다.
- **장치 선택 및 핫플러그 주의**: `deviceNumber`를 통한 개별 장치 선택은 Linux·macOS에서만 동작하며 Windows에서는 사실상 지원되지 않습니다. 세션 도중 키보드를 연결하거나 분리하면 캐시 문제가 생길 수 있으므로 실험 중 하드웨어 변경을 피합니다.

---
<sub>출처: [psychtoolbox.org/docs/KbCheck](https://psychtoolbox.org/docs/KbCheck) · 확인: 2026-12-22 · 관련: [KbName](KbName.md), [KbWait](KbWait.md), [DisableKeysForKbCheck](DisableKeysForKbCheck.md), [ListenChar](ListenChar.md), [KbQueueCreate](KbQueueCreate.md), [KbQueueCheck](KbQueueCheck.md)</sub>
