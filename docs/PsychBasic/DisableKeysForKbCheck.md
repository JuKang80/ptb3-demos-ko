# DisableKeysForKbCheck — KbCheck·KbWait에서 특정 키 무시 설정

> 📘 원문 번역본: [DisableKeysForKbCheck — 원문 충실 번역](../../docs-full-ko/PsychBasic/DisableKeysForKbCheck.md)

`KbCheck`와 `KbWait`가 무시할 키 코드(keycode) 벡터를 지정하고, 이전에 설정되어 있던 비활성화 키 코드 집합 `olddisabledkeys`를 반환합니다.

## 자주 쓰는 예시

```matlab
stuckKeys = [4, 6, 7];
oldDisabledKeys = DisableKeysForKbCheck(stuckKeys);  % 해당 키 코드를 KbCheck·KbWait에서 무시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `disablekeys` | `KbCheck`와 `KbWait`가 무시할 키 코드 벡터 | 생략 가능 (이전 설정 `olddisabledkeys` 반환) |

## 주의할 점

- 일부 노트북에서는 덮개 열림 상태나 제조사 특수 기능 키가 항상 눌린 상태(stuck key)로 보고되어 `KbWait`가 즉시 반환되거나 `KbCheck`가 항상 눌림(`1`)을 반환할 수 있습니다. 문제 키 코드를 찾아 이 함수로 제외하면 우회할 수 있습니다.
- `clear all`을 실행하면 비활성화 키 목록이 빈 상태로 초기화되므로 스크립트 초기화 이후에 다시 설정합니다.

---
<sub>출처: [psychtoolbox.org/docs/DisableKeysForKbCheck](https://psychtoolbox.org/docs/DisableKeysForKbCheck) · 확인: 2026-12-25 · 관련: [KbCheck](KbCheck.md), [KbWait](KbWait.md), [KbName](KbName.md), [FlushEvents](FlushEvents.md), [GetChar](GetChar.md), [CharAvail](CharAvail.md), [KbDemo](../PsychDemos/KbDemo.md)</sub>
