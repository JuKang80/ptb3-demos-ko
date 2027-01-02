# PsychKinectCore('Open') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychKinectCore-Open
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychKinectCore('Open') — Kinect 장치 연결 열기](../../docs/PsychHardware/PsychKinectCore-Open.md)

---

##### Psychtoolbox > PsychKinectCore.{mex*} 하위 함수

```matlab
kinectPtr = PsychKinect('Open' [, deviceIndex=0][, numbuffers=2][, bayerFilterMode=1]);
```

Microsoft Kinect 장치와의 연결을 열고 해당 장치의 핸들 `kinectPtr`을 반환합니다.

이 호출은 인덱스 `deviceIndex`에 해당하는 Kinect 장치를 열려고 시도하며, `deviceIndex`를 생략하면 처음 감지된 장치를 엽니다. 내부 저장소로 최대 `numbuffers`개의 프레임을 저장하는 n-버퍼 풀(n-buffered pool)을 사용하여 장치를 비디오 및 깊이 캡처용으로 구성합니다. `numbuffers`를 생략하면 이중 버퍼링(double-buffering)을 위해 기본값 `2`가 사용됩니다.

`bayerFilterMode`는 선택 인자이며 컬러 카메라의 센서 데이터에서 색상을 재구성하는 모드를 선택합니다.
- `1`(기본값)로 설정하면 `libfreenect` 드라이버에 내장된 느리고 최적화되지 않은 Bayer 필터 알고리즘을 사용하여 `'GetImage'` 함수를 통해 RGB 이미지를 반환합니다.
- `0`으로 설정하면 필터링을 비활성화하고 센서 원시 데이터만 담긴 2D 이미지를 반환하며, 이 경우 직접 후처리와 필터링을 수행해야 합니다.
- `2`로 설정하면 RGB 데이터 대신 깊이 카메라의 적외선 이미지 데이터를 반환합니다.
- `> 2`로 설정하면 다른 필터링 방식을 선택하도록 되어 있으나 아직 구현되지 않았습니다.

별도의 수고 없이 편리하게 RGB 이미지에 접근하려면 기본값을 사용하는 것이 좋습니다. 필터링되지 않은 원시 데이터는 Kinect 동작 시 CPU 부하가 훨씬 낮아 더 높은 프레임률을 얻을 수 있다는 장점이 있습니다. 또한 원시 데이터는 저장 메모리를 3분의 1만 필요로 하므로 `numbuffers` 값을 크게 설정할 때처럼 메모리 사용량이 중요한 경우에 유리합니다.

반환된 핸들은 장치를 제어하기 위해 다른 하위 함수들에 전달할 수 있습니다.

### 참고 (See also)
