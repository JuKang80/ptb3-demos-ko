# PsychKinectCore('GetImage') — 캡처한 프레임의 컬러 이미지 반환

- 원문: https://psychtoolbox.org/docs/PsychKinectCore-GetImage
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `[imageOrPtr, width, height, channels, extType, extFormat] = PsychKinect('GetImage', kinectPtr [, imtype=0][, returnTexturePtr=0]);`이에요. `GrabFrame`으로 가져온 프레임의 컬러 이미지 데이터를 반환해요.

`returnTexturePtr`이 0(기본값)이면 uint8 3차원 이미지 행렬을 반환해요. 행렬은 보통 효율을 위해, 즉 실시간 응용의 처리 속도를 높이려고 RGB 픽셀이 인터리브된 행 우선(row-major) 형식이에요.

`PsychKinect('Open')`의 선택 플래그 `bayerFilterMode`를 0으로 설정했으면, 후처리된 RGB 베이어 필터 데이터 대신 원본 컬러 센서 데이터를 담은 행 우선 2차원 행렬로 이미지를 반환해요. 이것도 효율 때문이에요. 베이어 필터 설정 2는 적외선 깊이 센서 원본 데이터를 담은 행 우선 2차원 행렬을 반환해요.

이미지 행렬을 표준 Matlab/Octave나 PTB 함수로 쓰려면, 예를 들어 이미지 처리 툴박스, imwrite(), imshow(), `Screen('MakeTexture')`에 넣으려면, 기대되는 Matlab/Octave의 평면 열 우선(column-major) 형식으로 변환해야 해요. 원문 예시는 채널마다 `retpixels(:,:,i) = transpose(squeeze(imageOrPtr(i, :, :)));`를 실행한 뒤 `imshow(retpixels);`로 보여 주는 방식이에요.

`imtype`을 1로 설정하면 RGB 카메라 이미지 대신 색상으로 코딩된 깊이 이미지를 반환해요.

`returnTexturePtr`이 1이면 LUMINANCE8이나 RGB8 직사각형 텍스처 버퍼를 가리키는 double로 인코딩된 메모리 포인터를 반환해요. PTB의 텍스처 시스템에 주입하려고 `Screen('SetOpenGLTextureFromMemPointer')`와 함께 써요. `extType`과 `extFormat`은 그 함수에 넘길 외부 형식과 타입 파라미터를 인코딩해요. 빠른 영상 표시 사용법은 KinectDemo.m을 예로 보라고 안내해요.

[역주] 원문은 이 대목에서 bayerFilterMode를 `bayerfilter`로 적고, 페이지 제목은 PsychKinectCore('GetImage')인데 호출 구문은 PsychKinect('GetImage', …)으로 적혀 있어요.
