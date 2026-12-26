# CMUBox — CMU·PST·Bitwhacker·fORP 반응 박스

- 원문: https://psychtoolbox.org/docs/CMUBox
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

CMU(Carnegie Mellon University) 박스와 PST(E-Prime) 시리얼 반응 버튼 박스를 조회하는 함수예요. StickOS 펌웨어를 올린 UBW32/Bitwhacker, 시리얼로 연결한 Curdes fORP, E-Prime 모드의 RTBox도 쓸 수 있어요.

Windows 사용자는 COM 포트를 제대로 설정하고 한 번 재부팅해야 타이밍이 맞아요. 장치 관리자 고급 설정에서 FIFO 크기를 1 Byte로 두거나 FIFO를 꺼야 하고, 그렇지 않으면 타임스탬프가 부정확해지거나 경고가 많이 뜰 수 있어요. USB-시리얼 변환기는 FTDI 제품만 잘 동작하는 것으로 검증됐어요.

## 명령

- `handle = CMUBox('Open', boxtype [, portName] [, options] [, debounceSecs=0.030] [, isInverted])` — 시리얼 포트에 연결된 박스를 열고 초기화해 handle을 반환해요. portName을 생략하면 처음 찾은 시리얼 포트를 쓰는데, 장치가 여러 개면 엉뚱한 포트에 붙어 멈출 수 있으니 명시하는 게 좋아요.
  - options: 'ftdi'(FTDI 변환기임을 알려 타이밍 최적화), 'norelease'(뗌·TTL 하강 이벤트는 보고하지 않음).
  - debounceSecs: Bitwhacker용 디바운스 간격, 기본 0.030초예요. 누른 뒤 모든 버튼이 이 시간 이상 떼어져 있어야 새 누름을 받아요.
  - isInverted: 입력 라인 9개에 대응하는 벡터로, 논리 low가 누름인지 뗌인지를 정해요. 기본은 low가 누름이에요.
- `CMUBox('Close', handle)` — 연결을 닫아요. 이후 handle은 무효예요.
- `evt = CMUBox('GetEvent', handle [, waitForEvent=0])` — 큐의 다음 이벤트를 반환해요. waitForEvent가 1이면 이벤트가 올 때까지 기다리고, 아니면 빈 구조체를 반환해요.
- `status = CMUBox('Status', handle)` — 박스 내부 상태를 구조체로 반환해요. 필드 구성은 원문에 없어 미확인이에요.

[역주] isInverted 설명이 서로 어긋나요. 본문은 "원소가 1이면 low가 누름"이라고 하는데, 예시 `isInverted = [0 0 0 0 1 1 1 1 1]`은 "처음 네 입력은 low가 누름, 마지막 다섯은 high가 누름"이라고 설명해요. 어느 쪽이 맞는지는 미확인이에요.

## boxtype

- 'bitwhacker' — StickOS 펌웨어의 UBW32/Bitwhacker를 반응 박스처럼 재설정해요.
- 'cmu' — CMU 시리얼 박스. 19.2 KBaud, 데이터 8비트, 스톱 1비트, 홀수 패리티를 가정해요.
- 'pst' — PST 박스 E-Prime 설정. 초당 800 샘플 스트리밍, 19200 Baud, 데이터 8비트, 스톱 1비트, 패리티 없음. 박스 설정이 다르면 실패하거나 멈춰요. 초당 1600 샘플이면 Serial-over-USB가 버티지 못할 수 있어요.
- 'forpserial-1' — fORP FIU-005 프로그램 스위치 1. PST 초당 800 샘플과 같아요.
- 'forpserial-0'·'-2'·'-4'·'-6' — 상태가 바뀔 때만 1바이트를 보내 더 효율적이라 권장돼요. 모드 0·4·6은 누름·트리거만, 모드 2는 뗌까지 보고해요.
- 'rtbox' — RTBox 단순 모드(전원 켠 직후 모드). 이벤트마다 1바이트를 보내요.
- 'lumina' — Cedrus Lumina 반응 박스.

## evt 필드

- evt.state: 버튼·입력 라인 상태를 담은 1바이트 값이에요. 1비트면 누름/활성, 0비트면 뗌/비활성이에요. Bitwhacker에서는 버튼 번호를 직접 담아요(0=전부 뗌, 1~7=TTL 입력 A1~A7 상승, 8·9=내장 USER·PRG 버튼). 한 번에 하나의 버튼이나 TTL 라인만 보고할 수 있어요.
- evt.time: 이벤트를 받은 시점의 GetSecs 타임스탬프예요. 네이티브 시리얼 포트는 보통 1~2 ms, Serial-over-USB는 최상의 경우 2~3 ms 지연을 예상해요.
- evt.trouble: 0이면 유효해요. 0이 아니면 타임스탬프를 믿을 수 없고, CMU/PST와 fORP 모드 1에서는 이후 타임스탬프도 전부 못 쓸 수 있어요. Bitwhacker와 fORP 모드 0·2·4·6은 현재 이벤트만 무효이고 이후는 회복돼요.

[역주] 원문의 "explicitely", "connnect", "sampes"는 오타예요.
