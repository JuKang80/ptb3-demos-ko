# KbQueueCreate — 백그라운드 키보드 이벤트 큐 생성

> 📘 원문 번역본: [KbQueueCreate — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbQueueCreate.md)

지정한 HID 입력 장치의 키·버튼 이벤트를 백그라운드 큐로 수집할 키보드 큐를 생성합니다. `KbCheck`·`KbWait`보다 짧은 키 입력을 놓치지 않고 누름·뗌 시각을 더 정확히 기록합니다.

## 자주 쓰는 예시

```matlab
keyList = zeros(1, 256);                        % 길이 256 double 벡터로 감지 키 목록 초기화
keyList([KbName('space'), KbName('ESCAPE')]) = 1;
KbQueueCreate([], keyList);                     % 기본 장치에 지정 키만 수집하는 큐 생성
KbQueueStart;                                   % 큐로 이벤트 전달 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | HID 장치 번호 (음수면 기본 장치; 키보드·키패드·마우스·조이스틱·게임패드·터치패드 버튼 지원) | 첫 번째 장치 (`KbCheck`와 동일) |
| `keyList` | 감지할 키를 지정하는 길이 256의 `double` 벡터 (`logical` 아님, `0`인 키는 무시) | 전체 키 허용 |
| `numValuators` | 추가 축·좌표 값의 최대 개수 (포인팅·조이스틱 위치 `2` 이상, 터치스크린 `4` 이상) | `0` |
| `numSlots` | 이벤트 버퍼 최대 저장 개수 (동적 이동 데이터 수집 시 기본값보다 크게 설정 권장) | `10000` |
| `flags` | 특수 동작용 OS별 플래그 (`PsychHID KbQueueCreate?`로 지원 목록 확인) | `0` |
| `windowHandle` | 입력을 연결할 온스크린 창 핸들 (Linux/X11 외 시스템에서는 무시) | `0` (모든 창·화면 입력 수신) |

## 주의할 점

- **호출 순서와 수명 주기**: `KbQueueCreate`를 먼저 호출하지 않거나 `KbQueueRelease` 호출 뒤 다른 `KbQueue*` 함수를 부르면 오류가 발생합니다. 생성만으로는 수집이 시작되지 않으므로 `KbQueueStart` 또는 `KbQueueWait`를 이어서 호출합니다(장치·키 목록 변경 시 `KbQueueRelease` 없이 재호출 가능).
- **버퍼 관리와 반복 입력 한계**: `KbEventGet`·`KbEventFlush`로 주기적으로 비우지 않아 `numSlots`가 가득 차면 새 이벤트 기록이 멈춥니다. `KbQueueCheck` 전 같은 키를 여러 번 누르면 처음·마지막 누름·뗌 시각만 복원되며, OS X 내부 큐는 최대 30개 이벤트 용량입니다.
- **명령 입력 기록 및 터치 장치**: 명령창에서 `KbQueueStart` 실행 시 누른 Enter 키의 뗌(release)이나 `KbQueueCheck` 입력 키도 큐에 기록될 수 있습니다. 터치 장치는 `TouchQueueCreate`·`TouchEventGet` 전용 함수를 권장합니다.

---
<sub>출처: [psychtoolbox.org/docs/KbQueueCreate](https://psychtoolbox.org/docs/KbQueueCreate) · 확인: 2026-12-26 · 관련: [KbQueueStart](KbQueueStart.md), [KbQueueStop](KbQueueStop.md), [KbQueueCheck](KbQueueCheck.md), [KbQueueWait](KbQueueWait.md), [KbQueueFlush](KbQueueFlush.md), [KbQueueRelease](KbQueueRelease.md), [KbEventGet](KbEventGet.md), [TouchQueueCreate](TouchQueueCreate.md), [TouchEventGet](TouchEventGet.md)</sub>
