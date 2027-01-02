# PsychKinectCore('Start') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychKinectCore-Start
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychKinectCore('Start') — 영상·깊이 캡처 시작](../../docs/PsychHardware/PsychKinectCore-Start.md)

---

##### Psychtoolbox > PsychKinectCore.{mex*} 하위 함수

```matlab
[starttime, fps, cwidth, cheight, dwidth, dheight] = PsychKinect('Start', kinectPtr [, dropframes=0]);
```

Kinect 장치 `kinectPtr`의 비디오 및 깊이 캡처 동작을 시작합니다.

내부 버퍼 큐(bufferqueue)로의 캡처 동작을 시작합니다. 컬러 프레임과 깊이 프레임은 `PsychKinect('GrabFrame', ...);` 호출을 통해 큐에서 폴링·대기·추출(dequeue)한 뒤 `'GetXXX'` 함수들로 가져올 수 있습니다.
데이터는 `'Open'` 함수에서 크기가 설정된 내부 링버퍼(ringbuffer)에 저장됩니다. 선택 플래그 `dropframes`는 버퍼가 가득 찼을 때 가장 오래된 프레임을 버릴지(`=1`), 아니면 가장 최근 프레임을 버릴지(`=0`)를 결정합니다.

이 함수는 캡처 시작 시각 `starttime`, 공칭 프레임률 `fps`, 컬러 이미지 너비 `cwidth` 및 높이 `cheight`, 깊이 이미지 너비 `dwidth` 및 높이 `dheight`를 반환합니다.

### 참고 (See also)
