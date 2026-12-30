# KbKeysAction — 눌린 키에 따라 값 올리고 내리기

> 📘 원문 번역본: [KbKeysAction — 원문 충실 번역](../../docs-full-ko/PsychBasic/KbKeysAction.md)

눌린 키 상태에 따라 지정한 값을 증가하거나 감소한 새 값을 반환합니다.

## 자주 쓰는 예시

```matlab
luminance = KbKeysAction(keyCodes, 'a', 's', luminance, -50, 50);
depthValue = KbKeysAction(keyCodes, 'z', 'x', depthValue, -50, 50);
quitFlag = KbKeysAction(keyCodes, '', 'q', 0, 0, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `keyCodes` | 현재 눌린 키 상태를 담은 키코드 배열 | 필수 |
| 첫 번째 키 이름 (`'a'` 등) | 값을 바꿀 첫 번째 키 이름 (빈 문자열 `''` 지정 가능) | 필수 |
| 두 번째 키 이름 (`'s'` 등) | 값을 바꿀 두 번째 키 이름 | 필수 |
| 현재 값 (`luminance` 등) | 키 입력에 따라 조정할 기준 값 | 필수 |
| 하한·상한 (`-50`, `50` 등) | 예시에서 값 범위 경계로 전달하는 두 숫자 | 필수 |

## 주의할 점

- 공식 단독 문서 페이지에 상세 인자 설명 없이 예시 조각만 제공되므로, 정확한 증감 방향·증감 폭과 세부 동작은 로컬 `PsychBasic/KbKeysAction.m` 소스를 직접 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/KbKeysAction](https://psychtoolbox.org/docs/KbKeysAction) (단독 페이지 예시 요약) · 확인: 2026-12-25 · 관련: [KbCheck](KbCheck.md), [KbName](KbName.md)</sub>
