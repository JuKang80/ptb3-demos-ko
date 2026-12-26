# CedrusResponseBox('Open') — Cedrus 반응 박스 열기

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`handle = CedrusResponseBox('Open', port [, lowbaudrate])`

이름으로 지정한 시리얼 포트 `port`에 연결된 호환 반응 박스를 열어요. 포트 이름은 운영체제마다 달라서 Windows는 `COM2`, macOS는 `/dev/cu.usbserial-XXXXX`, Linux는 `/dev/ttyS0`나 `/dev/ttyUSB0` 같은 형태예요. 연결과 초기화·검사가 끝나면 다른 하위 명령에 쓸 장치 `handle`을 반환해요.

기본 전송 속도는 115200 Baud이고 박스의 DIP 스위치가 모두 `down` 위치여야 해요. 선택 인자 `lowbaudrate`를 1로 주면 여는 시점에 56 kBaud로 낮춰요. 통신 드라이버는 기본으로 Psychtoolbox의 IOPort를 써요(`ptb_cedrus_drivertype = 2`).

[역주] 원문의 `accross`는 across의 오타예요.
