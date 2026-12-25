# Datapixx('EnableDoutDinLoopback') — DOUT에서 DIN으로 내부 루프백 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableDoutDinLoopback
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableDoutDinLoopback');`

디지털 출력에서 디지털 입력으로 가는 내부 루프백을 켜요. 디지털 출력 비트에 프로그래밍한 값이 대응하는 디지털 입력 비트에 나타나요. 복잡한 트리거나 다른 디지털 출력 파형을 개발할 때 편리해요. 생성된 DOUT 파형은 DIN 로깅 시스템으로 살펴볼 수 있어요.

예제는 `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `DisableDoutDinLoopback`, `GetDinStatus`
