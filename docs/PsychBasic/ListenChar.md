# ListenChar — 문자 입력 듣기 켜고 끄기

> 📘 원문 번역본: [ListenChar — 원문 충실 번역](../../docs-full-ko/PsychBasic/ListenChar.md)

`GetChar`가 키보드 문자 입력을 수집하도록 듣기를 켜거나 끄고, MATLAB·Octave 명령창으로의 키 출력 억제 모드를 전환합니다.

## 자주 쓰는 예시

```matlab
ListenChar(2);                                  % 문자 수집 켜기 및 명령창 키 출력 억제
WaitSecs(1.0);                                  % 자극 제시 등 실험 구간 수행
ListenChar(0);                                  % 듣기 종료 및 버퍼 초기화(명령창 출력 복원)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `listenFlag` | 동작 모드 (`1`: 듣기 켜기, `0`: 듣기 끄기 및 버퍼 초기화, `2`: 듣기 켜기 + 명령창 출력 억제, `-1`: 문자 수집 없이 명령창 출력만 억제) | `1` (듣기 켜기) |

## 주의할 점

- **먹통 복구 주의**: `ListenChar(2)` 상태에서 스크립트가 오류로 중단되면 명령창 입력이 막힌 채 남을 수 있으며 `Ctrl+C`로 입력을 되살립니다. `-1`로 막은 뒤에는 `ListenChar(0)`으로만 해제할 수 있고, Windows MATLAB `-nojvm` 모드에서는 `2`가 조용히 무시됩니다.
- **`KbCheck`·`KbQueue` 권장**: `GetChar`·`CharAvail`·`FlushEvents`를 호출하면 듣기가 자동 시작되지만, 듣기 해제와 억제 모드 전환은 `ListenChar`로만 제어합니다. 정밀한 키 입력·반응시간 측정에는 `KbCheck`·`KbWait`·`KbQueue*` 계열을, 문자 단위 수집에는 `KbEventAvail`·`KbEventGet`을 권장합니다.
- **`KbQueue` 동시 사용 제약**: Windows 구버전 Java GUI, `-nojvm`·`-nodesktop`, MATLAB R2025a 이후 및 Octave에서는 기본 키보드에 대해 `GetChar` 계열과 `KbQueue` 계열을 동시에 쓸 수 없습니다. 한쪽을 쓰려면 다른 쪽을 `ListenChar(0)` 또는 `KbQueueRelease`로 먼저 해제합니다.

---
<sub>출처: [psychtoolbox.org/docs/ListenChar](https://psychtoolbox.org/docs/ListenChar) · 확인: 2026-12-22 · 관련: [GetChar](GetChar.md), [CharAvail](CharAvail.md), [FlushEvents](FlushEvents.md), [KbCheck](KbCheck.md), [KbWait](KbWait.md), [KbStrokeWait](KbStrokeWait.md), [KbQueueCreate](KbQueueCreate.md), [KbQueueRelease](KbQueueRelease.md), [KbEventAvail](KbEventAvail.md), [KbEventGet](KbEventGet.md)</sub>
