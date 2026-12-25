# Datapixx('GetDinDataOut') — 디지털 입력 핀 출력값 읽기

- 원문: https://psychtoolbox.org/docs/Datapixx-GetDinDataOut
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`doutValues = Datapixx('GetDinDataOut');`

DIN은 주로 디지털 입력 시스템으로 쓰이지만, 이 입출력을 뒤집어 최대 3.3V까지 출력을 구동할 수도 있어요. `GetDinDataOut`은 `SetDinDataDirection`으로 출력이 활성화된 각 핀에 구동되고 있는 데이터를 반환해요.

예제는 `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `SetDinDataDirection`, `SetDinDataOut`
