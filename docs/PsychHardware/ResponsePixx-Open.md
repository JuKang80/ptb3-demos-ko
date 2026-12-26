# ResponsePixx('Open') — 버튼 반응 수집 열기

- 원문: https://psychtoolbox.org/docs/ResponsePixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`ResponsePixx('Open' [, numSamples=1000][, bufferBaseAddress=12e6][, nrButtons=5]);`

버튼 반응 수집을 위해 ResponsePixx를 열어요. DataPixx의 24비트 디지털 입력 포트를 ResponsePixx 반응 버튼 박스의 버튼 반응을 받고 버튼 조명을 구동하도록 설정하고, 디지털 입력의 버튼 디바운싱을 켜요. 원문은 이 대목을 "Enabled button debouncing"이라고 적어요.
[역주] Enables가 맞는 표현으로 보여요.

선택 인자 `numSamples`는 기록할 버튼 전이의 최대 개수로, 생략하면 1000이에요. `bufferBaseAddress`를 주면 Datapixx 내부 로깅 버퍼의 메모리 시작 주소가 되고, 생략하면 12e6이에요. 원문 본문은 이 이름을 "bufferBasAddress"라고 적어요.
[역주] 호출 구문의 bufferBaseAddress와 표기가 달라요.

선택 인자 `nrButtons`는 조회할 버튼 수예요. DataPixx의 처음 16개 TTL 입력까지 최대 16개까지 가능하지만, 기본값은 현재 ResponsePixx 장치가 지원하는 최대인 5개예요.

이 함수는 반응 로깅을 시작하지 않아요. 수집 시작은 'StartNow'나 'StartAtFlip' 하위 함수로, 중지는 'StopNow'나 'StopAtFlip'으로 해요.
