# EyelinkGetKey — EyeLink 설정용 키보드 입력 읽기

> 📘 원문 번역본: [EyelinkGetKey — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkGetKey.md)

트래커 설정·캘리브레이션 루틴에서 사용할 키 입력을 읽고, 마지막 호출 시각을 `el.getkeytime`에 갱신합니다.

## 자주 쓰는 예시

```matlab
[key, el] = EyelinkGetKey(el);
if key == el.ESC_KEY
    break;
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `el` | `EyelinkInitDefaults`로 생성한 EyeLink 기본값 구조체 | 필수 |
| `key` *(반환)* | 감지된 키 코드 | — |
| `el` *(반환)* | `getkeytime` 타임스탬프가 갱신된 EyeLink 구조체 | — |

## 주의할 점

- 반환된 `el`을 다시 받아 두어야 마지막 키 조회 시각(`el.getkeytime`)이 정상적으로 유지됩니다.
- 경로는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkGetKey.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkGetKey](https://psychtoolbox.org/docs/EyelinkGetKey) · 확인: 2026-12-25 · 관련: [EyelinkInitDefaults](EyelinkInitDefaults.md), [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md), [Eyelink('SendKeyButton')](Eyelink-SendKeyButton.md)</sub>
