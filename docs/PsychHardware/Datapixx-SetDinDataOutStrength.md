# Datapixx('SetDinDataOutStrength') — 디지털 입력 핀 출력 구동 강도 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetDinDataOutStrength
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetDinDataOutStrength', strength);`

DIN은 주로 디지털 입력 시스템으로 쓰이지만, 이 입출력을 뒤집어 최대 3.3V까지 출력을 구동할 수도 있어요. `SetDinDataOutStrength`는 출력 구동 강도를 대략적으로 조절해요. 한 가지 용도는 불이 들어오는(illumunated) 반응 버튼의 밝기를 조절하는 거예요.

[역주] 원문의 "illumunated"는 "illuminated"의 오타예요.

`strength`는 0~1 범위여야 해요. 실제 구현에서는 전체 강도의 1/16 단위로 최소에서 최대까지 구동 강도를 바꿔요.

예제는 `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `SetDinDataDirection`, `SetDinDataOut`, `GetDinStatus`
