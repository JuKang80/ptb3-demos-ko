# PsychKinectCore('GetDepthImage') — 캡처 프레임의 깊이 이미지 반환

> 📘 원문 번역본: [PsychKinectCore('GetDepthImage') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychKinectCore-GetDepthImage.md)

`GrabFrame`으로 가져온 현재 Kinect 프레임의 깊이(depth) 데이터를 지정한 형식으로 반환합니다.

## 자주 쓰는 예시

```matlab
PsychKinect('GrabFrame', kinectPtr);
[depthZ, width, height] = PsychKinect('GetDepthImage', kinectPtr, 1, 0);   % 미터 단위 깊이
PsychKinect('ReleaseFrame', kinectPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `kinectPtr` | Kinect 장치 핸들 | 필수 |
| `format` | 반환 형식(`0`=원본 시차 2D double, `1`=미터 단위 깊이 z 2D double, `2`=`[x,y,z,r,g,b]` 정점 버퍼, `3`=`[x,y,z,tx,ty]` 정점 버퍼, `4`/`5`=`(xi,yi,z)` 셰이더용, `6`/`7`=정점 ID+원시값 GPU 복원용, `8`=전치된 `uint16` 원본 깊이 버퍼) | `0` |
| `returnTexturePtr` | `0`=MATLAB/Octave 행렬 반환, `1`=버퍼 메모리 포인터 반환(고속 경로) | `0` |
| `imageOrPtr`, `width`, `height`, `components`, `extFormat` *(반환)* | 깊이 행렬 또는 메모리 포인터 / 가로·세로 크기 / 성분 수 / 외부 포맷 코드 | — |

## 주의할 점

- `returnTexturePtr=1`로 받은 메모리 포인터는 `PsychKinect('ReleaseFrame', kinectPtr)`를 호출하는 즉시 무효화되므로 해제 전에 사용을 마쳐야 합니다.
- `format=8`은 가장 작고 빠른 `uint16` 원본 복사본을 반환하지만 전치(transposed) 형태이므로 MATLAB에서 쓰려면 `transpose()`가 필요합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychKinectCore-GetDepthImage](https://psychtoolbox.org/docs/PsychKinectCore-GetDepthImage) · 확인: 2026-12-26 · 관련: [PsychKinect](PsychKinect.md), [PsychKinectCore](PsychKinectCore.md), [PsychKinectCore('GrabFrame')](PsychKinectCore-GrabFrame.md), [PsychKinectCore('GetImage')](PsychKinectCore-GetImage.md), [PsychKinectCore('ReleaseFrame')](PsychKinectCore-ReleaseFrame.md)</sub>
