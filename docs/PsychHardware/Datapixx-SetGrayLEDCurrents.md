# Datapixx('SetGrayLEDCurrents') — PROPixx 그레이스케일 교정 전류 불러오기

- 원문: https://psychtoolbox.org/docs/Datapixx-SetGrayLEDCurrents
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetGrayLEDCurrents' [, index=0]);`

PROPixx를 그레이스케일(Grayscale) 모드로 교정해 뒀다면, 이 함수로 교정된 전류값을 불러올 수 있어요. TScope 모드와 RB3D, QUAD12X, GREY720, GREY3X 시퀀서에서 동작해요.

index는 0 또는 1이며, 어떤 교정을 불러올지 정해요.

[역주] 원문은 Grayscale로 적혀 있는데, 다른 Datapixx 문서에서는 Greyscale 표기도 쓰여요. 같은 그레이스케일 모드를 가리키는 것으로 보여요.

같이 보기: `SetPropixxDlpSequenceProgram`
