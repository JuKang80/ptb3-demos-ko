# PsychKinectCore('GetImage') — 캡처 프레임의 컬러·시각화 깊이 이미지 반환

> 📘 원문 번역본: [PsychKinectCore('GetImage') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-GetImage.md)

`GrabFrame`으로 가져온 현재 Kinect 프레임의 컬러 이미지(또는 색상 코딩된 깊이 이미지)를 반환합니다.

## 자주 쓰는 예시

```matlab
PsychKinect('GrabFrame', kinectPtr);
[rawImg, width, height] = PsychKinect('GetImage', kinectPtr, 0, 0);
rgbImg = permute(rawImg, [3 2 1]);   % 행 우선 인터리브 -> MATLAB RGB 형식으로 변환
PsychKinect('ReleaseFrame', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | Kinect 장치 핸들 | 필수 |
| `imtype` | `0`=RGB 컬러 카메라 이미지, `1`=색상으로 코딩된 깊이 이미지 | `0` |
| `returnTexturePtr` | `0`=`uint8` 행렬 반환, `1`=`Screen('SetOpenGLTextureFromMemPointer')`용 메모리 포인터(double 인코딩) 반환 | `0` |
| `imageOrPtr`, `width`, `height`, `channels`, `extType`, `extFormat` *(반환)* | 이미지 행렬 또는 텍스처 포인터 / 해상도·채널 수 / OpenGL 외부 타입·포맷 코드 | — |

## 주의할 점

- `returnTexturePtr=0`일 때 성능을 위해 RGB가 인터리브된 행 우선(row-major) 배열로 반환되므로, `imshow()`·`imwrite()`·`Screen('MakeTexture')`에 넘기려면 열 우선(column-major) RGB 형식으로 변환(`retpixels(:,:,i) = transpose(squeeze(imageOrPtr(i,:,:)))` 등)해야 합니다.
- `PsychKinect('Open')`에서 `bayerFilterMode`를 `0`으로 두면 원본 컬러 센서 2D 행렬을, `2`로 두면 적외선 깊이 센서 원본 2D 행렬을 반환합니다.
- 고속 실시간 표시는 `returnTexturePtr=1`과 `Screen('SetOpenGLTextureFromMemPointer')`를 조합하는 `KinectDemo.m` 방식을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-GetImage](https://psychtoolbox.org/docs/PsychKinectCore-GetImage) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('GrabFrame')](PsychKinectCore-GrabFrame.md), [PsychKinectCore('GetDepthImage')](PsychKinectCore-GetDepthImage.md), [PsychKinectCore('ReleaseFrame')](PsychKinectCore-ReleaseFrame.md)</sub>
