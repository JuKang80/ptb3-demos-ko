# Datapixx('ReadDinLog') — 디지털 입력 로그 데이터 읽기

- 원문: https://psychtoolbox.org/docs/Datapixx-ReadDinLog
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[logData, logTimetags, underflow] = Datapixx('ReadDinLog' [, numFrames]);`

Datapixx 내부 로그 버퍼의 디지털 입력 데이터를 로컬 호스트로 올려 받아요.

- `numFrames`는 올려 받을 프레임 수이며, `GetDinStatus`가 반환하는 `newLogFrames`를 넘으면 안 돼요. `numFrames` 인자가 없으면 `ReadDinLog`가 남은 로그 데이터를 전부 반환해요.
- `logData`는 수집된 디지털 입력 값의 행 벡터예요. 벡터의 각 열은 전이 이후 디지털 입력 0~15의 새 상태를 담은 부호 없는 정수예요.
- `logTimetags`는 수집 시간 태그의 행 벡터로, `logData`의 상태로 전이가 일어난 시점을 나타내요. 시간 태그는 Datapixx 전원 켜진 시점부터의 배정밀도 초 단위예요. 자극 시작 시점에 `SetMarker()`를 호출한 뒤 로그 시간 태그에서 `GetMarker()`를 빼면 반응 시간을 계산할 수 있어요.
- `underflow`는 `ReadDinLog` 호출이 너무 많은 프레임을 읽으면 1로 설정돼요. `GetDinStatus`가 반환하는 `newLogFrames` 필드는 `ReadDinLog`로 읽을 수 있는 최대 프레임 수를 나타내요. 이 수보다 많이 읽으면 언더플로가 발생해 로그 데이터에 오류가 생겨요. 언더플로 플래그를 반환하는 것에 더해, `GetDinStatus`가 반환하는 `numLogUnderflows` 필드도 증가해요.

예제는 `DatapixxSimonGame`, `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `SetDinLog`, `StartDinLog`, `StopDinLog`, `GetDinStatus`
