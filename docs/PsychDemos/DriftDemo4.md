# DriftDemo4 — 절차적 텍스처 셰이더로 격자 애니메이션

- 원문: https://psychtoolbox.org/docs/DriftDemo4
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

DriftDemo4는 새 `Screen('DrawTexture')` 명령으로 애니메이션 격자를 표시해요. 소속 폴더는 PsychDemos예요. 절차적 텍스처 매핑으로 격자를 빠르게 그리는 방법을 보여 주며, GLSL 셰이딩 언어와 버텍스·프래그먼트 셰이더를 지원하는 하드웨어에서만 동작해요. 키보드에서 아무 키나 누르면 데모가 끝나요.

> [역주] 원문은 fragmentshaders처럼 fragment와 shaders가 붙어 적혀 있어요.

격자는 텍스처에 인코딩되지 않고, 작은 알고리즘인 절차적 텍스처 셰이더가 그래픽 프로세서(GPU)에서 실행돼 그리는 동안 격자를 즉석에서 계산해요. 매우 빠르고 효율적이며, 격자의 모든 파라미터를 동적으로 바꿀 수 있어요. Gabor에 대한 비슷한 접근은 ProceduralGaborDemo를, 많은 Gabor 패치를 한 번에 그리는 매우 빠른 접근은 ProceduralGarboriumDemo를 보라고 안내해요. 그 데모는 이 데모의 설정 코드와 섞으면 많은 사인 격자를 그리도록 쉽게 바꿀 수 있다고 해요.

> [역주] 원문은 approach를 aproach로 적었어요.

사용법은 `DriftDemo4([angle=0][, cyclespersecond=1][, freq=1/360][, gratingsize=360][, internalRotation=0])`예요. 선택 인자 `angle`은 격자의 회전 각도(도), `gratingsize`는 2차원 격자 패치의 크기(픽셀), `freq`는 사인 격자의 주파수(픽셀당 사이클 수), `cyclespersecond`는 표류 속도(초당 사이클 수)예요. `internalRotation`은 직사각형 이미지 패치를 회전할지(기본값), 아니면 직사각형 패치 안의 격자를 회전할지를 정해요. 다만 어느 값일 때 어느 쪽인지는 원문에 적혀 있지 않아 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo4.m`이에요.
