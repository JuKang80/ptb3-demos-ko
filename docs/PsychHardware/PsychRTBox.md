# PsychRTBox — USTC RTBox 반응 시간 버튼 박스 드라이버

> 📘 원문 번역본: [PsychRTBox — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychRTBox.md)

USTC RTBox USB 반응 시간 버튼 박스(버튼 4개, 포토다이오드 빛 트리거, 외부 전자·스캐너 TR 트리거, TTL 출력)의 연결, 시계 동기화, 이벤트 수집 및 TTL 제어를 통합 수행하는 드라이버입니다.

## 자주 쓰는 예시

```matlab
boxHandle = PsychRTBox('Open');
PsychRTBox('Clear', boxHandle);
[eventTimes, events] = PsychRTBox('GetSecs', boxHandle, 0.1, 3.0, 1);
PsychRTBox('CloseAll');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'Open'`, `'Close'`, `'CloseAll'`, `'ClockRatio'`, `'SyncClocks'`, `'Start'`, `'Stop'`, `'Clear'`, `'Enable'`, `'Disable'`, `'GetSecs'`, `'BoxSecs'`, `'TTL'` 등 | 필수 |
| `handle` | `'Open'`이 반환한 RTBox 핸들(단일 박스 사용 시 생략 또는 `[]` 가능) | 열린 단일 박스 |
| `varargin` | 각 하위 명령에 필요한 타임아웃, 이벤트 종류, 디바운스 구간, TTL 코드 등 | 명령별 기본값 |

## 주의할 점

- 박스·펌웨어 v5까지 지원하도록 설계되었으나 Psychtoolbox 개발팀 실측은 v1.3 기준이며, 하드웨어 개발팀이 유지하는 별도 대체 드라이버 `RTBox`도 함께 배포됩니다.
- 내장 고해상도 시계로 타임스탬프를 버퍼링하며, 호스트 `GetSecs` 기준(`'GetSecs'`) 또는 박스 시계 원본·트리거 상대 시간(`'BoxSecs'`, `'light'` 등)으로 조회할 수 있습니다.
- 초기 모델(v1)에서는 외부 전자 펄스 포트가 모든 표준 TTL 장치와 호환되지 않을 수 있으므로 실험 전 실제 트리거 신호 감지를 반드시 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-23 · 관련: [PsychRTBox('Open')](PsychRTBox-Open.md), [PsychRTBox('GetSecs')](PsychRTBox-GetSecs.md), [PsychRTBox('SyncClocks')](PsychRTBox-SyncClocks.md), [PsychRTBox('ClockRatio')](PsychRTBox-ClockRatio.md), [PsychRTBox('TTL')](PsychRTBox-TTL.md), [PsychRTBox('CloseAll')](PsychRTBox-CloseAll.md)</sub>
