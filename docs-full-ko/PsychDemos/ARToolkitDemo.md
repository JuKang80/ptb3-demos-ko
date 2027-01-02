# ARToolkitDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ARToolkitDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ARToolkitDemo — ARToolkit 3D 마커 추적 데모](../../docs/PsychDemos/ARToolkitDemo.md)

---

##### > Psychtoolbox > PsychDemos

`ARToolkit`을 사용하여 실시간 영상(live-video)에서 3D 물체를 추적하고 시각화합니다.

### 사용법 (Usage)

```matlab
ARToolkitDemo([multiMarker = 2])
```

비디오 데이터를 캡처하고 `ARToolkit`으로 마커의 강체(rigid) 위치와 방향(orientation)을 탐지·추적한 뒤, 해당하는 3D 물체를 OpenGL을 통해 영상 위에 시각화하는 최소한의 데모입니다.

`ARToolkit`은 GNU/Octave에서 Psychtoolbox를 실행할 때만 지원되며, MATLAB에서는 지원되지 않는다는 점에 유의하십시오. 따라서 이 데모는 MATLAB에서 동작하지 않습니다.

### 매개변수 (Parameters)

- `multiMarker`: `2`(기본값)로 설정하면 단일 마커(single marker)를 추적합니다. `1`로 설정하면 단일 마커가 가려지는(occlusion) 상황에 더 강건하도록 이른바 다중 마커(multi marker) 또는 복합 마커(composite marker)를 추적합니다. `3`(`= 1 + 2`)으로 설정하면 두 유형의 마커를 동시에 추적하도록 되어 있지만, 아직 원활하게 동작하지는 않는 것으로 보입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ARToolkitDemo.m`
