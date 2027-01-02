# EyelinkCleanupHelper — 명령 창 문자 출력 복원 도우미

> 📘 원문 번역본: [EyelinkCleanupHelper — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkCleanupHelper.md)

실험 종료나 오류 복구 시 MATLAB 명령 창으로의 문자 출력을 복원하고 `GetChar` 등의 키 입력 차단을 해제하는 정리 도우미입니다.

## 자주 쓰는 예시

```matlab
try
    % EyeLink 실험 본문
catch
    EyelinkCleanupHelper;
    sca;
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(도우미 스크립트/함수)* | 명령 창 문자 출력 복원(`ListenChar(0)` 등)과 `GetChar` 계열 입력 상태 정리 수행 | — |

## 주의할 점

- 경로는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkOneLiners/EyelinkCleanupHelper.m`입니다.
- 실험이 예외로 중단되어 키보드 입력이 명령 창에 표시되지 않을 때 복구 루틴에서 함께 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkCleanupHelper](https://psychtoolbox.org/docs/EyelinkCleanupHelper) · 확인: 2026-12-24 · 관련: [EyelinkOneLiners](EyelinkOneLiners.md), [Eyelink('Shutdown')](Eyelink-Shutdown.md), [EyelinkToolbox](EyelinkToolbox.md)</sub>
