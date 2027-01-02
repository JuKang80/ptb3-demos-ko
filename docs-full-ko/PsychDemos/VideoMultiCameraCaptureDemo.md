# VideoMultiCameraCaptureDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VideoMultiCameraCaptureDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VideoMultiCameraCaptureDemo — 다중 카메라 동시 캡처 데모](../../docs/PsychDemos/VideoMultiCameraCaptureDemo.md)

---

##### > Psychtoolbox > PsychDemos

내장 비디오 캡처 엔진의 간단한 사용법을 시연합니다.

```matlab
VideoMultiCameraCaptureDemo([deviceIds=all][, syncmode=0][, movieName])
```

`VideoMultiCameraCaptureDemo`는 컴퓨터에 연결된 모든 카메라(또는 선택적 벡터 `'deviceIds'`로 지정된 카메라 부분집합)에서 동시에 캡처하고, 각 카메라의 비디오 피드를 개별 Psychtoolbox 윈도우에 표시합니다.

선택적 `'syncmode'` 플래그는 다중 카메라 캡처의 동기화 전략을 선택합니다: `0` = 없음(모두 자유 실행, free-running), `4` = 소프트웨어 동기화(Software sync), `8` = FireWire 버스 동기화(Firewire Bus-Sync), `16` = 하드웨어(TTL) 트리거 동기화(Hardware TTL trigger sync).

선택적 `'movieName'` 문자열을 제공하면 각 카메라의 비디오를 `movieName`과 고유한 카메라 번호로 구성된 전용 동영상 파일에 녹화할 수 있습니다.

기본적으로 640 x 480 픽셀 해상도에서 초당 30프레임의 캡처 속도를 요청하며, 캡처된 각 이미지의 타임코드(timecode)와 프레임 간격(interframe interval)을 각 윈도우의 왼쪽 상단 모서리에 표시합니다.

`ESCape` 키를 누르면 데모가 종료됩니다. 또한 10분 타임아웃에 도달하면 데모가 자동으로 종료됩니다.

이 데모에는 화질, CPU 부하, 속도 및 버스 대역폭 사용량 사이의 다양한 절충안을 선택할 수 있도록 카메라 측 Bayer 필터링 vs. 호스트 CPU 측 필터링 vs. 녹화 비디오 재생 시 오프라인 필터링 등을 실험해 볼 수 있는 여러 하드코딩된 매개변수가 들어 있습니다. 또한 높은 비트 깊이(> 8 bpc) 색상 및 휘도 형식, 무손실 비디오 녹화 등 여러 요소도 실험해 볼 수 있습니다. 필요에 맞게 변수를 변경하고 소스 코드를 주의 깊게 읽어 보십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VideoMultiCameraCaptureDemo.m`
