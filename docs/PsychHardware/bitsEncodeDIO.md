# bitsEncodeDIO — 화면 프레임에 동기화된 DIO 쓰기 인코딩

> 📘 원문 번역본: [bitsEncodeDIO — 원문 충실 번역](../../docs-full-ko/PsychHardware/bitsEncodeDIO.md)

- 원문: https://psychtoolbox.org/docs/bitsEncodeDIO
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`encodedDIOdata = bitsEncodeDIO(Mask, Data, Command, windowPtr, [setGammaTable])`

화면 프레임에 동기화해 DIO(디지털 입출력)를 쓰고 싶을 때 써요. 타이머 인터럽트를 각 프레임에 맞춰 동기화한다고 원문은 설명해요.

- `Mask`: DIO 마스크로, 정수여야 해요.
- `Data`: 정수 248개로 이뤄진 배열이에요.
- `Command`: 명령 코드예요.
- `windowPtr`: `Screen('OpenWindow')`가 돌려준 창 포인터예요.
- `setGammaTable`: 선택 인자예요. 1이면 비디오 카드 감마 테이블을 선형 함수로 설정하고, 0이면 감마 테이블이 이미 선형이라고 가정해요. 기본값은 1이에요.

파일 위치는 `Psychtoolbox/PsychHardware/BitsPlusToolbox/bitsEncodeDIO.m`이에요.
