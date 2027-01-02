# Eyelink('StartRecording') — 시선 데이터 기록 시작

> 📘 원문 번역본: [Eyelink('StartRecording') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-StartRecording.md)

EyeLink 트래커의 EDF 파일 기록과 링크 실시간 데이터 스트리밍을 시작합니다.

## 자주 쓰는 예시

```matlab
Eyelink('StartRecording');
WaitSecs(0.1);
errorCode = Eyelink('CheckRecording');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `file_samples` | EDF 파일에 샘플 기록 여부 | 트래커 기본 설정 |
| `file_events` | EDF 파일에 이벤트 기록 여부 | 트래커 기본 설정 |
| `link_samples` | 이더넷 링크로 샘플 전송 여부 | 트래커 기본 설정 |
| `link_events` | 이더넷 링크로 이벤트 전송 여부 | 트래커 기본 설정 |
| `startrecording_error` *(반환)* | 기록 시작 오류 코드(선택 반환값) | — |

## 주의할 점

- 기록 시작 직후 몇 십 밀리초(`WaitSecs(0.1)`)를 기다린 뒤 `Eyelink('CheckRecording')`으로 정상 기록 상태를 확인하는 패턴이 일반적입니다.
- 선택 인자를 지정할 때는 앞 인자를 건너뛸 수 없으므로 4개 순서대로 전달합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-StartRecording](https://psychtoolbox.org/docs/Eyelink-StartRecording) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Stoprecording')](Eyelink-Stoprecording.md), [Eyelink('CheckRecording')](Eyelink-CheckRecording.md), [Eyelink('EyeAvailable')](Eyelink-EyeAvailable.md)</sub>
