# CedrusResponseBox — Cedrus XID 반응 버튼 박스 드라이버

> 📘 원문 번역본: [CedrusResponseBox — 원문 충실 번역](../../docs-full-ko/PsychHardware/CedrusResponseBox.md)

시리얼 포트 또는 USB-시리얼 에뮬레이션으로 연결된 Cedrus 반응 박스(RB-530~830, Lumina 등 XID 호환 모델)에서 버튼 입력·타임스탬프·RJ-45 TTL 입출력을 제어하는 함수입니다.

## 자주 쓰는 예시

```matlab
boxHandle = CedrusResponseBox('Open', 'COM3');          % 연결 열기(실험 시작 시 1회)
CedrusResponseBox('FlushEvents', boxHandle);            % 이전 이벤트 비우기
evt = CedrusResponseBox('WaitButtonPress', boxHandle);  % 버튼 누름 대기
CedrusResponseBox('Close', boxHandle);                  % 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cmd` | 하위 명령(`'Open'`, `'Close'`, `'CloseAll'`, `'GetButtons'`, `'WaitButtonPress'`, `'FlushEvents'`, `'GetBaseTimer'`, `'SetConnectorMode'` 등) | 필수 |
| `handle` | `'Open'`이 반환한 반응 박스 핸들(`'Open'`·`'CloseAll'` 제외) | 명령별 필수 |
| `varargin` | 각 하위 명령에 필요한 추가 인자(`port`, `lowbaudrate`, `nSamples`, `mode` 등) | 명령별 기본값 |

## 주의할 점

- `'Open'`, `'Close'`, `'GetDeviceInfo'`는 느리므로 실험 시작과 끝에서 한 번씩만 호출하고, 시행 루프 안에서는 `'FlushEvents'`, `'GetButtons'`, `'WaitButtonPress'` 같은 빠른 명령을 사용합니다.
- 공식 문서는 운영체제·드라이버와 무관하게 Cedrus 장치 통신이 불안정해 재연결이 잦을 수 있다고 경고하며, 높은 신뢰성이 필요하면 다른 반응 박스 사용을 권장합니다.
- `'GetBaseTimer'`, `'ResetRTTimer'`, `'RoundTripTest'`, `'ReadInputLines'`는 실행 전 큐에 대기 중인 이벤트를 자동으로 삭제합니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-23 · 관련: [CedrusResponseBox('Open')](CedrusResponseBox-Open.md), [CedrusResponseBox('GetButtons')](CedrusResponseBox-GetButtons.md), [CedrusResponseBox('WaitButtonPress')](CedrusResponseBox-WaitButtonPress.md), [CedrusResponseBox('FlushEvents')](CedrusResponseBox-FlushEvents.md), [CedrusResponseBox('Close')](CedrusResponseBox-Close.md), [CedrusResponseBox('SetConnectorMode')](CedrusResponseBox-SetConnectorMode.md)</sub>
