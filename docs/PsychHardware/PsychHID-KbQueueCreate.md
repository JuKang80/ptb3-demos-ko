# PsychHID('KbQueueCreate') — 입력 이벤트 큐 생성

> 📘 원문 번역본: [PsychHID('KbQueueCreate') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-KbQueueCreate.md)

키보드, 키패드, 마우스, 조이스틱, 터치스크린 등 HID 입력 장치의 이벤트를 백그라운드에서 수집할 큐를 생성합니다.

## 자주 쓰는 예시

```matlab
keyList = zeros(1, 256);
keyList([KbName('LeftArrow'), KbName('RightArrow'), KbName('ESCAPE')]) = 1;
PsychHID('KbQueueCreate', deviceIndex, keyList);
PsychHID('KbQueueStart', deviceIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 HID 입력 장치 번호 | 기본 키보드(없으면 첫 키패드·마우스) |
| `keyFlags` | 기록할 키·버튼 마스크 벡터(`1`=기록, `0`=무시) | 모든 키·버튼 기록 |
| `numValuators` | 마우스 좌표·조이스틱 축·터치 압력 등 추가 valuator 채널 수 | `0` |
| `numSlots` | 이벤트 버퍼 최대 저장 용량(초과 시 기록 중단·경고) | `10000` |
| `flags` | 큐 옵션 플래그(`+1`=Linux 키 반복 억제, `+2`=Linux 키 반복 허용, `+4`=Linux·Windows 원시 valuator 델타) | `0` |
| `windowHandle` | 연결할 온스크린 창 핸들(창 시스템별 옵션) | `0` |

## 주의할 점

- MS-Windows에서는 여러 키보드나 마우스를 개별 열거할 수 없으므로 `deviceNumber` 지정이 대체로 적용되지 않습니다.
- 마우스·조이스틱·터치스크린처럼 초당 수백 건이 발생하는 연속 입력을 긴 시행 동안 수집할 때는 `numSlots`를 기본값(`10000`)보다 넉넉히 잡아야 합니다.
- 사용이 끝난 큐는 반드시 `PsychHID('KbQueueRelease')`로 해제합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-KbQueueCreate](https://psychtoolbox.org/docs/PsychHID-KbQueueCreate) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('KbQueueStart')](PsychHID-KbQueueStart.md), [PsychHID('KbQueueStop')](PsychHID-KbQueueStop.md), [PsychHID('KbQueueCheck')](PsychHID-KbQueueCheck.md), [PsychHID('KbQueueFlush')](PsychHID-KbQueueFlush.md), [PsychHID('KbQueueRelease')](PsychHID-KbQueueRelease.md), [KbQueueCreate](../PsychBasic/KbQueueCreate.md)</sub>
