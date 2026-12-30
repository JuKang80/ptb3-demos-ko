# RestrictKeysForKbCheck — KbCheck·KbWait가 검사할 키 제한

> 📘 원문 번역본: [RestrictKeysForKbCheck — 원문 충실 번역](../../docs-full-ko/PsychBasic/RestrictKeysForKbCheck.md)

`KbCheck`·`KbWait` 등이 검사할 키보드 키를 지정한 키코드 목록으로 제한하고, 직전 활성 키 목록(`oldEnableKeys`)을 반환합니다. 노트북 고정 키(stuck key) 문제를 우회하거나 macOS에서 키 검사 속도를 높일 때 사용합니다.

## 자주 쓰는 예시

```matlab
escKey = KbName('ESCAPE');
spaceKey = KbName('space');
oldEnableKeys = RestrictKeysForKbCheck([escKey, spaceKey]); % 지정한 키만 검사
RestrictKeysForKbCheck([]);                                 % 모든 키 다시 활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `enablekeys` | `KbCheck`·`KbWait`가 검사할 키코드 벡터 (빈 벡터 `[]` 전달 시 모든 키 재활성화) | 선택 (전체 복원은 `[]` 전달) |

## 주의할 점

- `clear all`을 실행하면 활성 키 제한이 초기화되어 모든 키가 다시 활성화되므로 실험 초기화 후 필요하면 다시 설정합니다.
- 일부 노트북에서는 덮개 열림·닫힘 센서나 제조사 고유 특수 키가 항상 눌린 상태(stuck key)로 보고되어 `KbWait`가 즉시 반환될 수 있습니다. 실험에 필요한 키만 지정하면 원치 않는 키를 모두 무시해 우회할 수 있습니다.
- macOS에서는 `KbCheck` 실행 시간이 검사할 키 개수에 비례하므로 검사 키를 제한하면 속도가 크게 향상됩니다.

---
<sub>출처: [psychtoolbox.org/docs/RestrictKeysForKbCheck](https://psychtoolbox.org/docs/RestrictKeysForKbCheck) · 확인: 2026-12-25 · 관련: [KbCheck](KbCheck.md), [KbWait](KbWait.md), [KbName](KbName.md), [DisableKeysForKbCheck](DisableKeysForKbCheck.md), [FlushEvents](FlushEvents.md), [GetChar](GetChar.md), [CharAvail](CharAvail.md), [KbDemo](../PsychDemos/KbDemo.md)</sub>
