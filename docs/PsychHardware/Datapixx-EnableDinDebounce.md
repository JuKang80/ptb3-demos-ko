# Datapixx('EnableDinDebounce') — 디지털 입력 디바운스 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableDinDebounce
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableDinDebounce');`

디지털 입력에 30밀리초 디바운스 구간을 켜요. 첫 DIN 전이는 바로 기록되지만, 뒤이어 오는 전이는 다음 30ms 동안 무시돼요. 버튼 박스의 접점 바운스(contact bounce) 잡음을 없애는 데 쓸 수 있어요.

예제는 `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `DisableDinDebounce`, `GetDinStatus`
