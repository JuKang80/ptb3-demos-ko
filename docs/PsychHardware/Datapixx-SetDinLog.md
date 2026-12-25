# Datapixx('SetDinLog') — 디지털 입력 전이 로깅 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetDinLog
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetDinLog' [, bufferBaseAddress=12e6] [, numBufferFrames=1000]);`

디지털 입력 전이 로깅을 설정해요. 로그는 디지털 입력의 상승·하강 에지를 시간 태그와 함께 보고하며, 버튼 박스 반응을 모니터링하거나 병렬 포트 데이터를 읽는 가장 좋은 방법이에요.

- `bufferBaseAddress`는 Datapixx 안에 기록된 데이터를 담을 RAM 버퍼의 시작 주소를 지정해요. `StartDinLog`를 호출한 뒤 `ReadDinLog`로 이 주소에서 기록된 데이터를 올려 받으세요.
- `numBufferFrames`는 Datapixx RAM 안 로그 버퍼의 원하는 크기를 지정해요. 이 버퍼는 순환 구조라서, `ReadDinLog`를 잇달아 호출하는 사이에 기록되는 전이를 전부 담을 만큼 커야 해요. `GetDinStatus`가 반환하는 `newLogFrames`는 마지막 `ReadDinLog` 호출 이후 기록된 전이 수를 알려줘요.

첫 `StartDinLog` 호출 앞에는(preceeded) 로그를 초기화하고 지우는 `SetDinLog` 호출이 있어야 해요.

[역주] 원문의 "preceeded"는 "preceded"의 오타예요.

`SetDinLog`를 한 번 호출한 뒤에는 `StartDinLog`와 `StopDinLog`를 여러 번 호출해 로깅을 켜고 끌 수 있어요. 기록되는 시간 태그는 하드웨어에서 마이크로초 정밀도로 구현돼요.

예제는 `DatapixxSimonGame`, `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `EnableDinDebounce`, `StartDinLog`, `StopDinLog`, `GetDinStatus`, `ReadDinLog`
