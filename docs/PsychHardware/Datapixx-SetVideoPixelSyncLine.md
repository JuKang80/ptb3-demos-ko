# Datapixx('SetVideoPixelSyncLine') — 픽셀 동기 래스터 라인 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoPixelSyncLine
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoPixelSyncLine', rasterLine [, singleLine=1] [, blankLine=1]);`

픽셀 동기 래스터 라인 동작을 설정해요. Datapixx 레지스터 캐시 쓰기는 사용자가 정한 픽셀 시퀀스가 나타날 때까지 늦출 수 있어요. 덕분에 신호 입력이나 출력을 마이크로초 정밀도로 비디오에 동기화할 수 있어요. Datapixx를 리셋한 뒤의 기본 동작은 비디오 프레임 안 어디에서든 픽셀 시퀀스를 인식하는 것이고, 이 명령은 픽셀 시퀀스를 래스터 라인 하나에서만 인식할지 설정해요.

- `rasterLine`: 래스터 라인을 지정해요.
- `singleLine`: 기본값 1이면 픽셀 동기를 `rasterLine`에서만 인식해요. 0을 넘기면 어느 래스터 라인에서든 픽셀 시퀀스를 인식해요.
- `blankLine`: 기본값 1이면 `rasterLine`을 항상 검게 표시해요. 디스플레이를 보는 사람에게 픽셀 시퀀스가 있는 것을 사실상 숨기는 셈이에요. 0을 넘기면 `rasterLine`을 보통 비디오로 표시해요.

같이 보기: `RegWrPixelSync`, `GetVideoStatus`
