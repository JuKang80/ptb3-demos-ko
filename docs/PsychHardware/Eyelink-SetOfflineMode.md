# Eyelink('SetOfflineMode') — 트래커를 오프라인(유휴) 모드로 전환

> 📘 원문 번역본: [Eyelink('SetOfflineMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-SetOfflineMode.md)

EyeLink 트래커를 유휴(idle) 상태로 전환하고 모드 전환이 완료될 때까지 기다립니다.

## 자주 쓰는 예시

```matlab
Eyelink('Stoprecording');
Eyelink('SetOfflineMode');
Eyelink('CloseFile');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 현재 연결된 트래커를 오프라인 모드로 전환하고 완료 대기 | — |

## 주의할 점

- EDF 파일을 닫거나 전송하기 전, 혹은 트래커 설정 명령(`Eyelink('Command')`)을 안전하게 적용하기 전에 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-SetOfflineMode](https://psychtoolbox.org/docs/Eyelink-SetOfflineMode) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('WaitForModeReady')](Eyelink-WaitForModeReady.md), [Eyelink('Stoprecording')](Eyelink-Stoprecording.md), [Eyelink('CloseFile')](Eyelink-CloseFile.md)</sub>
