# PsychKinectCore('GetDepthImage') — 캡처한 프레임의 깊이 이미지 반환

- 원문: https://psychtoolbox.org/docs/PsychKinectCore-GetDepthImage
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `[imageOrPtr, width, height, components, extFormat] = PsychKinect('GetDepthImage', kinectPtr [, format=0][, returnTexturePtr=0]);`이에요. `GrabFrame`으로 가져온 프레임의 깊이 이미지 데이터를 반환해요.

`returnTexturePtr`이 0(기본값)이면 Matlab/Octave에서 처리할 행렬을 반환하고, 1이면 버퍼를 가리키는 메모리 포인터를 반환해요.

`format`이 반환 데이터의 종류를 정해요.

- 0 = 원본 시차(disparity) 이미지를 정수값을 담은 2차원 double 행렬로 반환해요.
- 1 = 깊이 z 이미지를 z 거리가 미터 단위인 2차원 double 행렬로 반환해요.
- 2 = 3차원 표면 메시를 정의하는 (x,y,z) 정점과 정점마다의 (R,G,B) 색상값을 담은 정점 버퍼를 반환해요. 원소마다 [x,y,z,r,g,b]예요.
- 3 = 3차원 표면 메시를 정의하는 (x,y,z) 정점과 정점의 (tx,ty) 텍스처 좌표를 담은 정점 버퍼를 반환해요. 원소마다 [x,y,z,tx,ty]예요.
- 4/5 = 깊이 센서의 센서 픽셀 위치 (xi,yi)와 복원한 z값을 담은 (xi,yi,z) 정점 버퍼를 반환해요. 속도 향상을 위해 정점 셰이더에서 후처리해야 해요.
- 6/7 = 깊이 센서의 각 센서 위치를 유일하게 식별하는 정점 ID와 그 위치의 원본 센서값을 담은 정점 버퍼를 반환해요. 3차원 복원 전체를 최대 속도를 위해 GPU의 정점 셰이더에서 해요.
- 8 = 원본 깊이 버퍼를 전치한 복사본을 uint16 버퍼로 반환해요. 원본 데이터를 가장 compact하고 효율적으로 반환하는 방식이며, 전치 형식도 효율 때문이에요. 반환된 2차원 데이터 행렬은 직접 transpose()해야 해요.

대안으로 16비트 부호 없는 정수 원본 깊이 버퍼를 가리키는 메모리 포인터를 반환할 수도 있어요. 주의하라고 적혀 있는데, 현재 버퍼를 `ReleaseFrame`으로 해제하는 순간 포인터가 무효가 돼요. 이게 빠른 경로예요.

[역주] 원문은 depths sensor처럼 depths를 쓰고, reconstructin은 reconstruction의 오타이며, id's처럼 소유격 표기를 써요. 또 PsychKinectCore 메인 페이지 사용법 목록에서는 이 함수의 반환값이 extType·extFormat으로 적혀 있어 단독 페이지의 components·extFormat과 달라 실제 반환값 이름은 미확인이에요. 페이지 제목은 PsychKinectCore('GetDepthImage')인데 호출 구문은 PsychKinect('GetDepthImage', …)으로 적혀 있어요.
