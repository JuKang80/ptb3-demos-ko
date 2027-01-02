# PsychKinectCore('GetDepthImage') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychKinectCore-GetDepthImage
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychKinectCore('GetDepthImage') — 캡처 프레임의 깊이 이미지 반환](../../docs/PsychHardware/PsychKinectCore-GetDepthImage.md)

---

##### Psychtoolbox > PsychKinectCore.{mex*} 하위 함수

```matlab
[imageOrPtr, width, height, components, extFormat] = PsychKinect('GetDepthImage', kinectPtr [, format=0][, returnTexturePtr=0]);
```

`'GrabFrame'`으로 가져온 프레임의 깊이 이미지 데이터를 반환합니다.

`returnTexturePtr`가 `0`(기본값)이면 MATLAB/Octave에서 처리할 수 있는 행렬을 반환합니다.

`returnTexturePtr`가 `1`이면 버퍼에 대한 메모리 포인터를 반환합니다.

`format`은 반환되는 데이터의 형식을 정의합니다.

- `0` = 정수 값을 담은 2D double 행렬로 원시 시차 이미지(raw disparity image)를 반환합니다.
- `1` = 미터 단위의 z 거리를 담은 2D double 행렬로 깊이 z-이미지(depths z-image)를 반환합니다.
- `2` = 3D 표면 메시를 정의하는 `(x,y,z)` 정점과 각 정점의 `(R,G,B)` 색상 값을 담은 정점 버퍼(vertex buffer)를 반환합니다. → 요소당 `[x,y,z,r,g,b]`.
- `3` = 3D 표면 메시를 정의하는 `(x,y,z)` 정점과 정점의 `(tx,ty)` 텍스처 좌표를 담은 정점 버퍼를 반환합니다. → 요소당 `[x,y,z,tx,ty]`.
- `4`/`5` = 깊이 센서의 센서 픽셀 위치 `(xi,yi)`와 재구성된 z 값을 정의하는 `(xi,yi,z)` 정점 버퍼를 반환합니다. 속도 향상을 위해 버텍스 셰이더(vertex shader)에서 후처리가 필요합니다.
- `6`/`7` = 깊이 센서의 각 센서 위치를 고유하게 식별하는 정점 ID와 해당 위치의 원시 센서 값을 담은 정점 버퍼를 반환합니다. 최대 속도를 위해 전체 3D 재구성이 GPU의 버텍스 셰이더에서 수행됩니다.
- `8` = 원시 깊이 버퍼의 전치(transposed) 사본을 담은 `uint16` 버퍼를 반환합니다. 이는 원시 데이터를 반환하는 가장 간결하고 효율적인 방법입니다. 전치된 형식 역시 효율성 때문입니다. 반환된 2D 데이터 행렬에 직접 `transpose()`를 호출해야 합니다.
  또는 16비트 부호 없는 정수 원시 깊이 버퍼에 대한 메모리 포인터를 반환합니다. 주의(CAUTION): 현재 버퍼가 `'ReleaseFrame'`으로 해제되는 즉시 이 포인터는 무효화됩니다! 이는 고속 경로(fast-path)입니다.

### 참고 (See also)
