# BitsPlusBlank — Bits++ CLUT를 0으로 초기화

> 📘 원문 번역본: [BitsPlusBlank — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsPlusBlank.md)

화면을 보호하거나 출력 강도를 완전히 차단하기 위해 Cambridge Research Systems Bits++ 장치의 CLUT 값을 모두 `0`으로 설정하는 함수입니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
BitsPlusBlank(screenNumber);  % 지정한 화면의 Bits++ CLUT를 0으로 비움
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screen` | CLUT를 0으로 초기화할 대상 화면 번호 또는 창 포인터 | 필수 |

## 주의할 점

- 온스크린 창이 이미 열려 있는 상태에서는 호출하지 않는 것이 권장됩니다.
- Bits++ 장치가 프레임버퍼 로드 모드에서 정상 동작하는 환경에서 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusBlank](https://psychtoolbox.org/docs/BitsPlusBlank) · 확인: 2026-12-24 · 관련: [BitsPlusSetClut](BitsPlusSetClut.md), [BitsPlusEncodeClutRow](BitsPlusEncodeClutRow.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
