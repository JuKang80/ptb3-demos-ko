# BubbleDemo — 시선 중심 버블 디스플레이 데모

- 원문: https://psychtoolbox.org/docs/BubbleDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

`BubbleDemo(mode, ms, myimgfile)`

일반적인 버블 디스플레이의 데모 구현이에요. 입력 이미지 하나를 받아 이미지 처리를 거쳐 두 이미지를 만들어요. 하나는 피험자가 응시하는(아이트래커 기준) 화면 위치에 보여 줄 이미지이고, 다른 하나는 피험자 시야 주변부에 보여 줄 이미지예요. 두 이미지는 가우시안 가중 마스크(조리개)를 통해 서로 블렌딩돼요. 마스크는 시선 중심에 놓이고 두 이미지 사이를 부드럽게 전환하게 해요.

이는 공간 가우시안 가중 마스크를 기반으로 두 이미지를 합성하는 OpenGL 알파 블렌딩의 응용을 보여 줘요. 합성은 그래픽 하드웨어가 수행해요. 같이 보기는 PsychDemos, MovieDemo, DriftDemo예요. 인자 `mode`, `ms`, `myimgfile`의 의미는 원문에 설명이 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/BubbleDemo.m`이에요.

[역주] 원문의 "were", "peripery", 소문자 "gaussian"은 오타·표기로 보여요.
