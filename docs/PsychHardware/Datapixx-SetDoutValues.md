# Datapixx('SetDoutValues') — 디지털 출력 값 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetDoutValues
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetDoutValues', bitValues [, bitMask = hex2dec('00FFFFFF')])` — `bitMask`에 설정된 24개 비트마다, 디지털 출력을 대응하는 `bitValues` 값으로 설정해요. `bitMask`의 기본값은 모든 비트가 켜진 상태라서, `bitValues`가 모든 디지털 출력을 덮어써요.

예제는 `DatapixxDout*Demo` 파일들을 보세요.

같이 보기: `GetDoutValues`, `SetDoutSchedule`, `EnableDoutDinLoopback`
