# PsychRTBox('Open') — RTBox 열기

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`handle = PsychRTBox('Open' [, deviceID] [, skipSync=0]);`

연결된 RTBox를 열어 성공하면 장치 핸들 `handle`을 돌려줘요. 이후 하위 명령에서 이 핸들로 박스를 가리켜요. 기본값으로는 모든 USB 포트(정확히는 USB-Serial 포트)를 스캔해 처음 찾은 박스에 연결해요. 선택 인자 `deviceID` 이름 문자열로 사용할 박스를 지정할 수도 있는데, 박스 이름이거나 박스가 연결된 USB-Serial 포트 이름이에요. 이렇게 하면 모든 포트 스캔을 피하고 박스가 여러 대일 때 구분할 수 있어요.

RTBox를 한 대만 쓰면 이후 하위 함수에 `handle`을 지정하지 않아도 돼요. `[]`로 지정하거나 생략하면 드라이버가 열려 있는 유일한 박스를 써요. 선택 인자 `skipSync`를 1로 두면 열기 루틴이 초기 시계 동기화를 하지 않아요. 기본값으로는 초기 시계 동기화를 수행해요.

[역주] 원문 하위 명령 목록 제목은 "currently suppported"로 supported의 오타예요.
