# Eyelink — SR-Research EyeLink 제어 메인 MEX 함수

> 📘 원문 번역본: [Eyelink — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink.md)

MATLAB과 Octave에서 SR-Research EyeLink 시선 추적기의 연결, 파일 관리, 캘리브레이션, 시선 기록, 이벤트 전송을 제어하는 메인 MEX 함수입니다.

## 자주 쓰는 예시

```matlab
Eyelink('Initialize');                        % 트래커 연결
Eyelink('OpenFile', 'sub01.edf');             % EDF 파일 열기
Eyelink('StartRecording');                    % 시선 기록 시작
Eyelink('Message', 'TRIAL_START %d', 1);      % 이벤트 마커 기록
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subfunction` | 하위 명령 이름(`'Initialize'`, `'OpenFile'`, `'StartRecording'`, `'Message'`, `'Command'`, `'Shutdown'` 등) | 생략 시 전체 하위 명령 목록 출력 |
| `varargin` | 선택한 하위 명령에 전달할 인자(개별 도움말은 `Eyelink('명령?')`로 확인) | 명령별 기본값 |

## 주의할 점

- 실행 전 SR-Research 런타임 라이브러리와 EyeLink Developers Kit(sr-support.com)가 설치되어 있어야 합니다.
- 선택 인자를 지정할 때는 앞쪽 인자를 건너뛰지 않고 순서대로 전달해야 합니다.
- 주요 명령군은 연결(`Initialize`, `Shutdown`), 파일(`OpenFile`, `ReceiveFile`), 캘리브레이션(`StartSetup`, `DriftCorrStart`), 기록·취득(`StartRecording`, `NewestFloatSample`, `GetQueuedData`), 통신(`Command`, `Message`, `TrackerTime`)으로 구성됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink](https://psychtoolbox.org/docs/Eyelink) · 확인: 2026-12-23 · 관련: [EyelinkToolbox](EyelinkToolbox.md), [Eyelink('Initialize')](Eyelink-Initialize.md), [Eyelink('StartRecording')](Eyelink-StartRecording.md), [Eyelink('Message')](Eyelink-Message.md), [EyelinkDemos](EyelinkDemos.md)</sub>
