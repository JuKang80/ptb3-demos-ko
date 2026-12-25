# Datapixx('StartDinLog') — 디지털 입력 전이 로깅 시작

- 원문: https://psychtoolbox.org/docs/Datapixx-StartDinLog
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StartDinLog');`

디지털 입력 비트 0~15의 전이 로깅을 시작해요. 디지털 입력의 상승·하강 에지를 기록하며, 버튼 박스 반응을 모니터링하는 가장 좋은 방법이에요. 전이가 감지될 때마다 로그에 전이의 시간 태그와 디지털 입력의 새 상태를 담은 기록이 추가돼요. 실제 하드웨어 로깅은 다음 `RegWr*` 명령으로 시작돼요.

첫 `StartDinLog` 호출 앞에는(preceeded) 로그를 초기화하고 지우는 `SetDinLog` 호출이 있어야 해요.

[역주] 원문의 "preceeded"는 "preceded"의 오타예요.

`SetDinLog`를 한 번 호출한 뒤에는 `StartDinLog`와 `StopDinLog`를 여러 번 호출해 로깅을 켜고 끌 수 있어요.

예제는 `DatapixxSimonGame`, `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `EnableDinDebounce`, `SetDinLog`, `StopDinLog`, `GetDinStatus`, `ReadDinLog`
