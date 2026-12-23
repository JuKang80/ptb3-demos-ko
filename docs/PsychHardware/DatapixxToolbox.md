# DatapixxToolbox — VPixx DATAPixx 하드웨어 툴박스 개요

- 원문: https://psychtoolbox.org/docs/DatapixxToolbox
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (개요 페이지 전체 요지)

버전 0.9, 2009년 8월 문서예요. VPixx Technologies의 DATAPixx 하드웨어와 연결하는 MATLAB/Octave 함수 모음이에요.

## DATAPixx 특징 (원문 목록 요약)

- 시각과학용 데이터 수집·그래픽 시스템이에요.
- 노트북·PC에서 DVI 입력을 받아요.
- 동기화된 VGA 출력 2개를 16비트 비디오 DAC로 내보내요.
- 16비트 아날로그 입력 16채널을 채널당 최대 200kHz로 동시에 샘플링해요.
- 16비트 아날로그 출력 4채널을 채널당 최대 1MHz로 동시에 갱신해요.
- 스테레오 오디오 입출력을 최대 96kHz로 샘플링해요.
- 시간 태그가 붙는 TTL 입력 24개와 TTL 출력 24개가 있어요.
- 모든 디지털·아날로그·오디오 출력 전이는 비디오 주사(refresh)에 마이크로초 정밀도로 맞춰 시작할 수 있고, 입력 수집도 같은 정밀도로 주사에 대응시킬 수 있어요.

기본 기능은 MEX 파일 하나에 구현돼 있고, DatapixxDemos 폴더에 데모 M 파일들이 들어 있어요. 쓸 수 있는 함수 전체 목록은 MATLAB 명령창에 `Datapixx`라고 입력하면 나오고, 개별 하위 명령 설명은 명령 뒤에 물음표를 붙여 봐요(예: `Datapixx SetDacSchedule?`).

Linux에서 root 없이 쓰려면 권한 규칙 파일(60-vpixx-permissions.rules)을 /etc/udev/rules.d/에 한 번 복사해요. 복사할 때만 관리자 권한이 필요하고, 이후에는 특별 권한 없이 쓸 수 있어요.
