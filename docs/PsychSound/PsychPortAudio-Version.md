# PsychPortAudio('Version') — 드라이버 버전 조회

> 📘 원문 번역본: [PsychPortAudio('Version') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-Version.md)

현재 설치된 `PsychPortAudio` 드라이버의 버전 정보를 MATLAB 구조체로 반환합니다.

## 자주 쓰는 예시

```matlab
paVersion = PsychPortAudio('Version');
disp(paVersion);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 입력 인자 없이 호출하며 드라이버 버전 정보가 담긴 구조체를 반환 | — |

## 주의할 점

- 실험 환경 기록이나 드라이버 호환성 점검 시 반환 구조체를 출력해 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-Version](https://psychtoolbox.org/docs/PsychPortAudio-Version) · 확인: 2026-12-23 · 관련: [PsychPortAudio](PsychPortAudio.md), [GetDevices](PsychPortAudio-GetDevices.md), [Verbosity](PsychPortAudio-Verbosity.md)</sub>
