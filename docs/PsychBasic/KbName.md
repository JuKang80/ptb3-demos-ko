# KbName — 키코드와 키 이름 서로 바꾸기

> 📘 원문 번역본: [KbName — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbName.md)

`KbCheck` 방식의 키코드와 키 이름을 서로 변환합니다. 운영체제마다 다른 키 이름 체계를 통일하거나 플랫폼별 키코드 대응표를 조회할 때도 사용합니다.

## 자주 쓰는 예시

```matlab
KbName('UnifyKeyNames');                        % 모든 OS에서 macOS 기준 키 이름으로 통일
escKey = KbName('ESCAPE');                      % 키 이름을 키코드로 변환
spaceKey = KbName('space');                     % 스페이스바 키코드 조회
pressedKeyName = KbName(keyCode);               % 키코드(또는 논리 벡터)를 키 이름으로 변환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `arg` | 키 이름 문자열(키코드 반환), 키코드(키 이름 반환), 또는 특수 명령(`'UnifyKeyNames'`, `'KeyNames'`, `'KeyNamesOSX'`, `'KeyNamesOS9'`, `'KeyNamesWindows'`, `'KeyNamesLinux'`) | 1초 대기 후 `KbCheck`로 현재 눌린 모든 키 이름을 셀 배열로 반환 (실행용 Return 키 감지 방지) |

## 주의할 점

- **OS 간 이식성**: 새 실험 스크립트 맨 앞에서 `KbName('UnifyKeyNames')`를 호출하고, 숫자 키코드를 직접 적지 않고 `KbName`으로 변환해 사용합니다. OS와 키보드에 따라 같은 이름에 여러 키가 배정되면 키코드가 단일 값이 아니라 벡터로 반환될 수 있습니다.
- **US 배열 고정 및 키 기준 동작**: `KbName`은 문자가 아니라 물리적 키를 다루며, OS 키보드 배열 설정과 무관하게 항상 US 키보드 배열을 가정합니다(예: 독일 배열에서는 `Y`와 `Z`가 서로 반대로 보고될 수 있음).
- **라벨 표기 규칙**: 키에 인쇄된 기본 라벨을 따릅니다(`]}` 키는 `]`, 스페이스바는 `space`, 숫자패드 `5`와 QWERTY `5%` 구분). 위치로만 구분되는 키는 `left_shift`처럼 `left_`·`right_` 접두사를 붙이며, 좌우 구분 가능 여부는 OS마다 다릅니다.

---
<sub>출처: [psychtoolbox.org/docs/KbName](https://psychtoolbox.org/docs/KbName) · 확인: 2026-12-22 · 관련: [KbCheck](KbCheck.md), [KbWait](KbWait.md), [KbQueueCreate](KbQueueCreate.md)</sub>
