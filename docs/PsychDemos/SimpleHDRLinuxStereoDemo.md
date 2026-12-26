# SimpleHDRLinuxStereoDemo — Linux HDR 스테레오 표시 데모

- 원문: https://psychtoolbox.org/docs/SimpleHDRLinuxStereoDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `SimpleHDRLinuxStereoDemo([imfilename])`

호환되는 HDR 스테레오 디스플레이 구성에서 HDR 이미지를 불러와 보여 줘요. 아무 키나 누르면 데모가 종료돼요.

`imfilename`은 불러올 HDR 이미지의 선택 파일명이에요. 생략하면 Matlab에 번들된 표준 HDR 데모 이미지를 불러오고, 기본 데모 이미지가 없으면 중단돼요. 현재는 `.hdr` RGBE 이미지만 지원해요.

설명은 SimpleHDRDemo를 보라고 해요. 같은 데모이지만 Linux 전용 PsychImaging 태스크인 PsychImaging('AddTask', 'General', 'UseStaticHDRHack', hdrMeta)로 켜는 특수 Linux 해킹을 통해 Linux와 X11에서 입체로 표시해요. 설명과 배경 정보, 설정 안내는 PsychImaging 도움말의 UseStaticHDRHack 절을 보라고 해요.

파일 위치는 `Psychtoolbox/PsychDemos/SimpleHDRLinuxStereoDemo.m`이에요.

[역주] 원문의 "same demos" 복수형 표기는 원문 표기로 보여요. `hdrMeta` 인자의 의미는 원문에 설명이 없어 미확인이에요.
