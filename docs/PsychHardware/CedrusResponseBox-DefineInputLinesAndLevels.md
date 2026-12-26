# CedrusResponseBox('DefineInputLinesAndLevels') — 입력 라인·수준 정의

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`CedrusResponseBox('DefineInputLinesAndLevels', handle, inputlines, logiclevel, debouncetime)`

커넥터에서 어느 라인이 입력인지 정의해요. `inputlines`는 입력 라인의 번호를 담은 벡터이고, 나머지 라인은 모두 출력 라인으로 지정돼요. 예를 들어 inputlines = [0, 2, 4]이면 라인 0, 2, 4가 입력이 되고 남은 라인 1,3,5,6,7이 출력이 돼요. `logiclevel`은 입력 라인의 기본 TTL 수준이 낮음(logiclevel=1)인지 높음(logiclevel=0)인지를 알려줘요. 예를 들어 logiclevel = 1이면 라인이 기본적으로 낮게 당겨져 있어, 수준이 TTL 높음 상태로 올라갈 때 활성 높음 상태를 감지해요. 인자 `debouncetime`은 입력 라인의 디바운스 시간(밀리초)이어야 해요. 입력 라인에서 이벤트가 발생한 뒤 박스는 than 입력 라인의 이후 이벤트를 `debouncetime`밀리초 동안 전부 무시해요.

[역주] 원문의 "than"은 that의 오타로 보여요.

이는 XiD 명령 'a4', 'a50', 'a51', 그리고 'a6'에 대응해요.

[역주] 원문은 이 프로토콜을 앞부분에서는 XID, 이 항목에서는 XiD로 표기해요.

이 명령은 커넥터가 `'GeneralPurpose'`로 설정됐을 때만 유효해요.
