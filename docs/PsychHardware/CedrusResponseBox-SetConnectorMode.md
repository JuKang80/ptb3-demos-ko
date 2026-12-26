# CedrusResponseBox('SetConnectorMode') — 액세서리 커넥터 모드 설정·조회

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[currentMode] = CedrusResponseBox('SetConnectorMode', handle [, mode])`

외부 액세서리 커넥터의 동작 모드를 설정하거나 조회해요. `mode`는 다음 문자열 중 하나예요.

- `'GeneralPurpose'`: 핀의 입력/출력 배정을 `DefineInputLinesAndLevels` 하위 명령으로 자유롭게 프로그래밍할 수 있고, 출력 라인은 `SetOutputLineLevels` 명령을 쓸 때만 바뀌어요. 커넥터가 스스로 상태를 바꾸지 않아요.
- `'ReflectiveContinuous'`: 라인 수준이 버튼 상태를 반영해요. 버튼을 누르면 라인이 활성화되고, 버튼을 떼면 다시 비활성화돼요.
- `'ReflectiveSinglePulse'`: 박스 버튼을 누르면 출력 라인에 펄스 1회가 보내져요. 뗄 때는 아무것도 보내지 않아요.
- `'ReflectiveDoublePulse'`: 박스 버튼을 누르면 출력 라인에 펄스 1회가 보내지고, 버튼을 뗄 때 펄스가 한 번 더 보내져요.

`mode`를 생략하면 현재 모드를 조회해 반환 인자 `currentMode`로 돌려줘요. `mode`를 주면 아무것도 반환하지 않아요.
