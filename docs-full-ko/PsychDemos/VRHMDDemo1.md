# VRHMDDemo1 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VRHMDDemo1
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VRHMDDemo1 — VR 헤드셋 3D 스테레오 표시 데모](../../docs/PsychDemos/VRHMDDemo1.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

`VRHMDDemo1` — VR 헤드셋에서 MOGL OpenGL을 통해 3D 스테레오 화면을 표시합니다.

이 데모는 Psychtoolbox의 `PsychVRHMD()` 드라이버를 사용하여 가상현실 헤드 마운트 디스플레이(VR HMD)에 입체시(stereoscopically)로 렌더링된 3D 장면을 표시하는 방법을 보여 줍니다. HMD의 위치와 방향은 머리 추적(head tracking)으로 추적되며, 추적된 머리 자세(head pose)를 사용해 3D 장면(여기서는 "Happy teapot land") 안의 관찰자 위치를 잡습니다. 당연히 이 데모는 지원되는 HMD 중 하나가 컴퓨터에 연결되어 있어야 작동합니다.

사용법:

```matlab
VRHMDDemo1([multiSample=4][, fountain=1][, checkerboard=0][, gpumeasure=0][, debugView=0][, doSeparateEyeRender]);
```

### 선택적 매개변수 (Optional parameters):

- `'multiSample'`: 0이 아닌 값으로 설정하면 멀티샘플 안티앨리어싱(multi-sample anti-aliasing)을 활성화합니다. 화질이 향상될 수 있지만 GPU 부하도 증가합니다.
- `'fountain'`: `1`로 설정하면 주전자 주둥이에서 파티클 분수(particle fountain)도 함께 방출합니다. 보기는 좋지만 GPU 부하가 더 커집니다.
- `'checkerboard'`: `1`로 설정하면 일반 주전자 대신 체크무늬(checkerboard) 텍스처를 표시합니다.
- `'gpumeasure'`: `1`로 설정하면 `Screen`의 내장 함수를 사용해 VR 이미지 후처리(post-processing)에 소요된 GPU 시간을 측정합니다. `Screen('BeginOpenGL')`과 `Screen('EndOpenGL')` 사이에 소요된 시간은 측정되지 않으므로 실제 3D 렌더링 시간은 제외됩니다. 일부 VR 런타임은 자체 내장 측정 메커니즘과 충돌하여 `gpumeasure`에 문제를 일으킬 수 있으므로 오류나 오류 메시지가 발생할 수 있습니다. 예를 들어 2022년 12월 기준 대표적인 문제 사례는 SteamVR OpenXR 런타임으로, 콘솔에 OpenGL 오류 메시지가 쏟아집니다. 원인은 알 수 없으며 수 시간의 작업으로도 해결되지 않았습니다.
- `'debugView'`: `1`로 설정하면 VR 콘텐츠를 Psychtoolbox 온스크린 윈도우에도 함께 표시합니다. 성능에 영향을 줄 수 있습니다!
- `'doSeparateEyeRender'`: `1`로 설정하면 HMD 드라이버가 권장하는 최적화된 순서로 각 눈별 렌더 패스를 수행하고, 머리 추적 예측 정확도를 최적화하기 위해 각 렌더 패스 중에 눈별 카메라 행렬을 개별적으로 조회합니다. `0`으로 설정하면 양안 렌더링용 행렬을 동시에 조회하고 최적화되지 않을 수 있는 순서로 렌더링합니다. 후자는 조금 더 단순하지만 정확도가 떨어져 추가적인 움직임 아티팩트(motion artifacts)가 생길 수 있습니다. 설정을 생략하면 하위 HMD 드라이버에 최적 값을 질의합니다.
  참고로 최신 VR 런타임 중 `doSeparateEyeRender` 설정 `1`을 의미 있게 지원하는 런타임은 없습니다. 오래전에 단종된 구형 Oculus Rift DK1 및 DK2용 초기 OculusVR v0.5 런타임만 화질 향상을 위해 이를 지원했습니다. 따라서 최신 시스템에서는 항상 `0`이 올바른 설정이며, 기본값으로도 `0`이 선택됩니다.

아무 키나 누르면 데모를 종료합니다.

종료 시 각 프레임마다 GPU 처리 시간이 몇 밀리초 걸렸는지 보여 주는 타이밍 차트를 그립니다. 다만 버그가 많은 OSX 운영체제에서는 이 결과가 종종 부정확합니다!

- 마우스 좌/우 = 전역 카메라 좌/우 이동.
- 마우스 상/하 = 전역 카메라 상/하 이동.
- 마우스 상/하 + 왼쪽 마우스 버튼 누름 = 전역 카메라 전/후 이동.
- 마우스 좌/우 + 가운데 또는 오른쪽 버튼 누름: 시선 방향(heading) 변경.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/VRHMDDemo1.m`
