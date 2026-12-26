# ProceduralGarboriumDemo — 절차적 셰이더로 가보 패치 다수 그리기

- 원문: https://psychtoolbox.org/docs/ProceduralGarboriumDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

ProceduralGarboriumDemo는 절차적 가보(Gabor) 패치가 가득한 수족관 같은 화면을 보여 주는 데모예요. 소속 폴더는 PsychDemos예요. 사용법은 `ProceduralGarboriumDemo([ngabors=200])`이고, `ngabors`는 애니메이션 한 프레임에 들어가는 패치 수로 기본값은 200이에요.

`Screen('DrawTextures')` 명령으로 위치·크기·방향이 다른 가보 패치를 한꺼번에 빠르게 그리는 방법과, 알파 블렌딩과 Psychtoolbox 이미징 파이프라인으로 이미지 패치를 수학적으로 정확하게 선형 중첩하는 방법을 보여 줘요. Matlab에서 큰 이미지를 미리 계산해 텍스처로 그리는 대신 알파 블렌딩으로 계산을 그래픽 하드웨어에 넘기면 경우에 따라 100배 넘게 빨라질 수 있다고 해요.

가보 패치는 Matlab에서 원형 이미지를 미리 계산하지 않고, `CreateProceduralGabor()`로 만든 절차적 가보를 일반 `DrawTexture`·`DrawTextures` 명령으로 그려요. 실제 패치는 일반 텍스처 같은 이미지가 아니라 그릴 때마다 GLSL 셰이더 프로그램이 그래픽 카드 안에서 가보 공식을 즉석에서 계산해요. 그래서 큰 패치일수록 빠르고, 크기와 상관없이 리샘플링 아티팩트가 없으며, 대비·종횡비·공간 상수·주파수·위상·방향 같은 자극 파라미터를 매 다시 그리기 주기마다 행렬 재계산이나 속도 손실 없이 바꿀 수 있어요.

단점은 최신 그래픽 하드웨어(GPU)가 필요하고, 자극 정의 공식을 GLSL 셰이더 프로그램으로 구현해야 해서 Matlab보다 쓰기 어렵고 프로그래밍 오류에 덜 관대하다는 점이에요. 원문은 미리 정의된 기본 요소 집합에 제한되거나 가파른 학습 곡선을 감수해야 한다고 해요. 현재 PTB가 제공하는 이런 자극은 `CreateProcedural*` 함수 계열을 보라고 안내해요.

데모에서는 가보 패치들이 무작위 방향으로 움직이고, 겹치면 선형 중첩이 보여요. 위상이 이동하고 종횡비 변조로 맥동해 생물처럼 보이게 하며, 실행 중 자극 파라미터 변경을 보여 줘요. 키보드 아무 키나 누르면 종료해요. 부동소수점 프레임버퍼를 지원하는 최신 그래픽 하드웨어가 필요하며, 원문은 ATI Radeon X1000 이후와 NVidia GeForce 6000 이후를 예로 들어요.

[역주] 원문에 `this gabor patch is not a image`처럼 관사 오류(a → an), `predifined`(predefined의 오타), `GarboriumDemo)`의 괄호 어긋남이 있어요. 뜻은 위와 같이 읽었어요.

파일 위치는 `Psychtoolbox/PsychDemos/ProceduralGarboriumDemo.m`이에요.
