# VRHMDDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VRHMDDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VRHMDDemo — VR HMD 기본 설정 데모](../../docs/PsychDemos/VRHMDDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
VRHMDDemo([stereoscopic=1][, checkerboard=0][, withGazeTracking=0][, deviceindex=0])
```

Oculus VR Rift DK2 같은 VR HMD의 가장 기본적인 설정을 보여 주는 기초 데모입니다. 첫 번째로 연결된 HMD를 모노(mono) 또는 스테레오(stereo) 디스플레이로 사용하기 위해 필요한 절대 최소 단계(코드 한 줄)를 보여 줍니다.

`'stereoscopic'`을 `1`(기본값)로 설정하면 HMD를 입체시(stereoscopic) 디스플레이로 구성합니다. `0`으로 설정하면 단안(monoscopic) 디스플레이로 구성합니다.

`'checkerboard'`를 `1`로 설정하면 일반 테스트 이미지 대신 체크무늬(checkerboard) 패턴을 그립니다.

선택적 매개변수 `'withGazeTracking'`에 0이 아닌 값을 제공하면 시선 추적(eye tracking)을 지원하는 VR HMD에서 기본적인 시선 추적 테스트를 활성화합니다. 단, 이 기능은 최소한 v3.0.19.1 기준으로 아직 공식 Psychtoolbox 릴리스에는 포함되어 있지 않으며, 이 데모에 사용된 API는 매우 실험적이어서 하위 호환성이 깨지는 변경이 발생할 수 있다는 점에 유의하십시오!

`'deviceindex'`를 지정하면 해당 인덱스의 HMD를 선택합니다. 생략하면 첫 번째 HMD(`deviceindex 0`)가 선택됩니다.

이 데모는 정적인 단순 2D 이미지 한 장(또는 스테레오 모드에서는 이미지 쌍)을 렌더링한 뒤, 키가 눌릴 때까지 루프 안에서 계속 표시합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VRHMDDemo.m`
