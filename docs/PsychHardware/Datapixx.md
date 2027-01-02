# Datapixx — VPixx DataPixx 저수준 제어 MEX

> 📘 원문 번역본: [Datapixx — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx.md)

VPixx Technologies의 DATAPixx·VIEWPixx·PROPixx 계열 하드웨어의 DAC·ADC·디지털 I/O·오디오·비디오·터치·레지스터 동기화를 저수준으로 제어하는 MEX 함수입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');                % 장치 연결 열기
Datapixx('RegWrRd');             % 로컬 레지스터 캐시와 하드웨어 동기화
deviceTime = Datapixx('GetTime');% 전원 인가 후 경과 시간(초) 조회
Datapixx('Close');               % 장치 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subfunction` | 하위 명령 이름(`'Open'`, `'Close'`, `'RegWrRd'`, `'SetVideoMode'`, `'SetDacSchedule'`, `'StartDinLog'` 등) | 생략 시 전체 목록 출력 |
| `varargin` | 각 하위 명령에 필요한 매개변수(개별 도움말은 `Datapixx('명령?')`로 조회) | 명령별 기본값 |

## 주의할 점

- 대부분의 일반적인 실험 작업에서는 `Datapixx`를 직접 호출하기보다 고수준 드라이버인 `PsychDataPixx`와 `PsychImaging` 사용이 권장됩니다.
- 설정 변경 명령은 로컬 레지스터 캐시에만 기록되므로, 실제 하드웨어에 적용·동기화하려면 `RegWr`, `RegWrRd`, `RegWrVideoSync`, `RegWrPixelSync` 등을 호출해야 합니다.
- 주요 명령 계열은 장치 설정, 시스템 정보, DAC/ADC/DOUT/DIN/TOUCHPixx/오디오/마이크 스케줄·로깅, 비디오 모드·CLUT·스테레오·오버레이, PROPixx T-Scope·GCD, 레지스터 동기화로 나뉩니다. 전체 데모 개요는 `help DatapixxToolbox`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx](https://psychtoolbox.org/docs/Datapixx) · 확인: 2026-12-23 · 관련: [Datapixx('Open')](Datapixx-Open.md), [Datapixx('Close')](Datapixx-Close.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md), [PsychDataPixx](PsychDataPixx.md), [DatapixxToolbox](DatapixxToolbox.md), [DatapixxBasic](DatapixxBasic.md)</sub>
