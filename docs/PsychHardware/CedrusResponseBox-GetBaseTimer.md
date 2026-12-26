# CedrusResponseBox('GetBaseTimer') — 박스 기본 타이머 조회

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`evt = CedrusResponseBox('GetBaseTimer', handle [, nSamples=1])`

박스의 기본 타이머 현재 시각을 조회해요. 반환값은 초 단위이고 해상도는 밀리초예요. `evt.basetimer`는 타이머 시각으로, 시리얼 링크 수신 지연이 보정됐을 수 있어요. `evt.ptbreceivetime`는 데이터를 받은 시점에 PTB의 `GetSecs()`로 찍은 타임스탬프예요. `evt.ptbtime`은 기본 타이머 시각을 PTB `GetSecs` 시간으로 변환한 값인데, 변환이 가능할 때만 있고 불가능하면 이 필드 자체가 없어요.

모든 게 정상이면 `evt.ptbreceivetime`와 `evt.ptbtime`은 크게 다르지 않아야 해요. 차이가 크면 박스 연결에 타이밍 문제가 있거나, 컴퓨터 타이머 또는 tox의 하드웨어 타이머에 문제가 있거나, 두 타이머 사이에 상당한 시계 드리프트가 있다는 뜻이에요. 어느 경우든 반응 타이머 측정 등이 문제가 돼요.

[역주] 원문의 "tox"는 box의 오타예요.

주의: 이 명령은 타이머 조회를 하기 전에 큐에 대기 중인 이벤트를 자동으로 전부 버려요.

선택 인자 `nSamples`로 PTB 타이머와 반응 박스 타이머를 여러 번 재도록 지정할 수 있어요. 1보다 큰 값을 주면 원소가 `nSamples`개인 셀 배열이 반환되고, 각 원소가 측정 1회에 대응해요. 예를 들어 PTB 타이머와 박스 타이머가 서로 드리프트하는지 확인할 때 써요.
