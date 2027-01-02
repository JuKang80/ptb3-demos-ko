# EyelinkInit — EyeLink 시스템 및 연결 간편 초기화

> 📘 원문 번역본: [EyelinkInit — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkInit.md)

EyeLink 트래커 연결을 초기화하고, 실제 연결 실패 시 더미(dummy) 모드 전환과 디스플레이 콜백 등록을 한 번에 처리하는 래퍼 함수입니다.

## 자주 쓰는 예시

```matlab
dummyMode = 0;
[ok, dummyMode] = EyelinkInit(dummyMode, 1);
if ~ok
    error('EyeLink 초기화가 취소되거나 실패했습니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dummy` | `0`=실제 트래커 연결 시도(실패 시 더미 모드 선택 제공), `1`=강제 더미 모드(`InitializeDummy`) | `0` |
| `enableCallbacks` | `1`=기본 콜백(`PsychEyelinkDispatchCallback`) 활성, `0`=콜백·카메라 영상 비활성, 문자열=커스텀 콜백 함수명 | `1` |
| `result` *(반환)* | 초기화 성공 여부(`1`=성공, `0`=실패) | — |
| `dummy` *(반환)* | 최종 초기화 모드(`1`=더미 모드, `0`=실제 트래커 연결) | — |

## 주의할 점

- 저수준 `Eyelink('Initialize')`와 달리 성공 시 `1`, 실패 시 `0`을 반환합니다.
- 개발용 PC에 아이트래커가 연결되어 있지 않으면 `EyelinkInit(1)`로 더미 모드를 켜서 스크립트를 테스트할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkInit](https://psychtoolbox.org/docs/EyelinkInit) · 확인: 2026-12-25 · 관련: [Eyelink('Initialize')](Eyelink-Initialize.md), [Eyelink('InitializeDummy')](Eyelink-InitializeDummy.md), [EyelinkInitDefaults](EyelinkInitDefaults.md), [Eyelink('Shutdown')](Eyelink-Shutdown.md)</sub>
