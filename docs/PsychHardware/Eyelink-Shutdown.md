# Eyelink('Shutdown') — EyeLink 연결 및 라이브러리 종료

> 📘 원문 번역본: [Eyelink('Shutdown') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-Shutdown.md)

EyeLink 트래커와의 통신 연결을 닫고 드라이버 자원을 정리합니다.

## 자주 쓰는 예시

```matlab
Eyelink('SetOfflineMode');
Eyelink('CloseFile');
Eyelink('ReceiveFile');
Eyelink('Shutdown');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | EyeLink 연결을 종료하고 라이브러리 자원을 해제 | — |

## 주의할 점

- 실험 종료 시 또는 `try ... catch` 오류 복구 블록에서 호출해 연결이 열린 채 남지 않도록 합니다.
- EDF 파일을 로컬로 받으려면 `Eyelink('Shutdown')` 호출 전에 `Eyelink('ReceiveFile')`을 마쳐야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-Shutdown](https://psychtoolbox.org/docs/Eyelink-Shutdown) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Initialize')](Eyelink-Initialize.md), [Eyelink('CloseFile')](Eyelink-CloseFile.md), [Eyelink('ReceiveFile')](Eyelink-ReceiveFile.md)</sub>
