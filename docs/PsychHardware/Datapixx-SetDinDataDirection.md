# Datapixx('SetDinDataDirection') — 디지털 입력 방향 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetDinDataDirection
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetDinDataDirection', directionMask);`

DIN은 주로 디지털 입력 시스템으로 쓰이지만, 이 입출력을 뒤집어 최대 3.3V까지 출력을 구동할 수도 있어요. 비트를 출력으로 설정하려면 `directionMask`의 대응 비트를 세우세요.

예제는 `DatapixxSimonGame`, `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `SetDinDataOut`, `GetDinStatus`
