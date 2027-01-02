# DatapixxToolbox — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DatapixxToolbox
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DatapixxToolbox — VPixx DATAPixx 하드웨어 툴박스 개요](../../docs/PsychHardware/DatapixxToolbox.md)

---

##### > Psychtoolbox > PsychHardware > DatapixxToolbox

`DatapixxToolbox`
버전 0.9, 2009년 8월

`DatapixxToolbox`는 VPixx Technologies의 DATAPixx 하드웨어 툴박스와 연동하는 MATLAB/Octave 함수 모음입니다.

자세한 정보는 `http://www.vpixx.com/datasheets/ds_datapixx.pdf` 를 참고하십시오.

### DATAPixx 주요 기능

- 시각 과학(vision sciences)을 위한 데이터 획득 및 그래픽 시스템
- 노트북 또는 PC로부터 DVI 입력 수신
- 16비트 비디오 DAC를 갖춘 이중 동기화 VGA 출력 전송
- 채널당 최대 200 kHz로 동시 샘플링되는 16채널 16비트 아날로그 입력
- 채널당 최대 1 MHz로 동시 갱신되는 4채널 16비트 아날로그 출력
- 최대 96 kHz로 샘플링되는 스테레오 오디오 입력/출력
- 타임태그가 기록되는 전이(timetagged transitions)를 지원하는 24개 TTL 입력
- 24개 TTL 출력
- 모든 디지털/아날로그/오디오 출력 전이를 비디오 리프레시(video refresh)에 마이크로초 정밀도로 맞추어 개시 가능
- 모든 디지털/아날로그/오디오 입력 획득을 비디오 리프레시에 마이크로초 정밀도로 상관(correlate) 가능

`DatapixxToolbox`는 기본 기능을 단일 MEX 파일로 구현하며, `DatapixxDemos` 폴더에 데모 M-파일 모음을 포함합니다.

사용 가능한 전체 함수 목록을 보려면 MATLAB 명령 창에 `"Datapixx"`를 입력하십시오.

특정 Datapixx 하위 함수에 대한 설명을 보려면 명령 뒤에 물음표를 붙이면 됩니다(예: `Datapixx SetDacSchedule?`).

LINUX: MATLAB이나 Octave를 루트 사용자로 실행하지 않고(즉, 루트 로그인이나 `sudo` 명령 없이) 이 함수들을 사용하려면, `Psychtoolbox/PsychHardware/DatapixxToolbox/60-vpixx-permissions.rules` 파일을 시스템의 `/etc/udev/rules.d/` 폴더로 복사하십시오. 이 1회 복사에는 관리자 권한이 필요하지만, 그 이후에는 모든 사용자가 특별한 권한 없이 Datapixx 장치나 기타 VPixx 장치를 사용할 수 있습니다.

Peter April
이메일: `papril@vpixx.com`

Copyright (c) 2009, VPixx Technologies.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/DatapixxToolbox/Contents.m`
