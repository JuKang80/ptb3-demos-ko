# GarboriumDemo — 텍스처로 가보 패치 다수 그리기

- 원문: https://psychtoolbox.org/docs/GarboriumDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

GarboriumDemo는 가보(Gabor) 패치가 가득한 수족관 같은 화면을 보여 주는 데모예요. 소속 폴더는 PsychDemos예요. 사용법은 `GarboriumDemo([ngabors=200] [, internalRotation=0])`이고, `ngabors`는 애니메이션 한 프레임에 들어가는 패치 수로 기본값은 200이에요.

`Screen('DrawTextures')` 명령으로 위치·크기·방향이 다른 가보 패치를 한꺼번에 빠르게 그리는 방법과, 알파 블렌딩과 Psychtoolbox 이미징 파이프라인으로 이미지 패치를 수학적으로 정확하게 선형 중첩하는 방법을 보여 줘요. Matlab에서 큰 이미지를 미리 계산해 텍스처로 그리는 대신 알파 블렌딩으로 계산을 그래픽 하드웨어에 넘기면 경우에 따라 100배 넘게 빨라질 수 있다고 해요.

데모에서는 가보 패치들이 무작위 방향으로 움직이고, 겹치면 선형 중첩이 보여요. 보통은 가보 패치가 통째로 회전하는데, 내부 텍스처 회전(internal texture rotation)이라는 다른 회전 방식은 선택 인자인 두 번째 인자 `internalRotation`을 1로 설정해 고를 수 있어요. 키보드 아무 키나 누르면 종료해요. 부동소수점 프레임버퍼를 지원하는 최신 그래픽 하드웨어가 필요하며, 원문은 ATI Radeon X1000 이후와 NVidia GeForce 6000 이후를 예로 들어요.

[역주] 원문에 `gabor paches`(patches의 오타)가 있어요. 뜻은 위와 같이 읽었어요.

파일 위치는 `Psychtoolbox/PsychDemos/GarboriumDemo.m`이에요.
