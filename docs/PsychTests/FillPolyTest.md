# FillPolyTest — Screen('FillPoly') 오목 다각형 테스트

- 원문: https://psychtoolbox.org/docs/FillPolyTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. Screen('FillPoly')의 속도와 정확성을 테스트해요.

FillPoly는 볼록 다각형과 오목 다각형을 모두 그리지만 처리 방식이 달라요. 볼록 다각형은 GL_POLYGON으로 빠르게 그리고, 오목 다각형은 GLU 테셀레이터(tesselator)로 느리게 그려요.

이 테스트는 "나비(Butterfly)" 모양 오목 다각형을 그려서 FillPoly가 오목함을 제대로 감지하고 그리는지 확인해요. 오목함을 감지하지 못하면 GL_POLYGON을 쓰게 되고, 그러면 오목 다각형이 잘못 그려져요.

[역주] 원문 한 곳에 FillPoly가 `FillPolly`로 적혀 있어요. 오타로 보여요.

원본 파일은 `Psychtoolbox/PsychTests/FillPolyTest.m`이에요.
