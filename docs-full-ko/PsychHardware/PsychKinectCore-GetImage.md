# PsychKinectCore('GetImage') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychKinectCore-GetImage
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychKinectCore('GetImage') — 캡처 프레임의 컬러·시각화 깊이 이미지 반환](../../docs/PsychHardware/PsychKinectCore-GetImage.md)

---

##### Psychtoolbox > PsychKinectCore.{mex*} 하위 함수

```matlab
[imageOrPtr, width, height, channels, extType, extFormat] = PsychKinect('GetImage', kinectPtr [, imtype=0][, returnTexturePtr=0]);
```

`'GrabFrame'`으로 가져온 프레임의 컬러 이미지 데이터를 반환합니다.

`returnTexturePtr`가 `0`(기본값)이면 `uint8` 3D 이미지 행렬을 반환합니다. 이 행렬은 효율성, 즉 실시간 애플리케이션의 처리 속도 향상을 위해 보통 RGB 픽셀 인터리브드 행 우선(RGB pixel interleaved row-major) 형식으로 되어 있습니다.
`PsychKinect('Open')`에서 선택 플래그 `bayerFilterMode`를 `0`으로 설정한 경우, 역시 효율성을 위해 후처리된 RGB Bayer 필터 데이터 대신 원시 컬러 센서 데이터가 행 우선 2D 행렬로 반환됩니다.
`bayerfilter` 설정이 `2`이면 적외선 깊이 센서 원시 데이터가 행 우선 2D 행렬로 반환됩니다.
이 이미지 행렬을 표준 MATLAB/Octave 또는 PTB 함수(예: Image Processing Toolbox 입력, `imwrite()`, `imshow()`, `Screen('MakeTexture')`)와 함께 사용하려면 MATLAB/Octave가 기대하는 평면 열 우선(planar column-major) 형식으로 변환해야 합니다.

```matlab
for i = 1:channels
   retpixels(:,:,i) = transpose(squeeze(imageOrPtr(i, :, :)));
end
imshow(retpixels);
```

`imtype`을 `1`로 설정하면 RGB 카메라 이미지 대신 색상으로 코딩된 깊이 이미지(color-coded depth image)를 반환합니다.
`returnTexturePtr`가 `1`이면 `Screen('SetOpenGLTextureFromMemPointer')`를 통해 PTB의 텍스처링 시스템에 주입할 수 있도록, `LUMINANCE8` 또는 `RGB8` 사각형 텍스처 버퍼에 대한 double 인코딩 메모리 포인터를 반환합니다. `extType`과 `extFormat`은 `Screen('SetOpenGLTextureFromMemPointer')`에 전달할 적절한 외부 형식(external format) 및 타입(type) 매개변수를 인코딩합니다. 빠른 비디오 표시를 위해 이를 사용하는 방법은 예를 들어 `KinectDemo.m`을 참고합니다.

### 참고 (See also)
