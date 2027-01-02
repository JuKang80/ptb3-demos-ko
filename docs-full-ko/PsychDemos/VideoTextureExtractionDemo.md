# VideoTextureExtractionDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VideoTextureExtractionDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VideoTextureExtractionDemo — ARToolkit 라이브 비디오 3D 추적 데모](../../docs/PsychDemos/VideoTextureExtractionDemo.md)

---

##### > Psychtoolbox > PsychDemos

ARToolkit을 사용하여 실시간 비디오에서 3D 물체를 추적하고 시각화합니다.

사용법:

```matlab
ARToolkitDemo([lightson = 0][, objtype = 3][, multiMarker = 2])
```

비디오 데이터를 캡처하고 ARToolkit을 사용해 마커(marker)의 강체 위치와 방향(rigid position and orientation)을 감지·추적한 뒤, OpenGL을 통해 해당 3D 물체를 비디오 위에 시각화하는 최소 구성 데모입니다.

### 매개변수 (Parameters):

- `multiMarker`: `2`(기본값)로 설정하면 단일 마커(single markers)를 추적합니다. `1`로 설정하면 단일 마커가 가려지는 상황(occlusion)에 더 강한 이른바 다중 마커(multi markers) 또는 복합 마커(composite markers)를 추적합니다. `3`(= 1+2)으로 설정하면 두 종류의 마커를 동시에 추적해야 하지만, 아직 잘 작동하지 않는 것으로 보입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VideoTextureExtractionDemo.m`
