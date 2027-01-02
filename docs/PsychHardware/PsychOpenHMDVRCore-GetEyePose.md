# PsychOpenHMDVRCore('GetEyePose') — 렌더 패스별 한쪽 눈 포즈 조회

지정한 렌더 패스(`0` 또는 `1`)에 해당하는 한쪽 눈의 포즈 벡터, 대상 눈 인덱스 및 OpenGL 모델뷰 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
for renderPass = 0:1
    [eyePose, eyeIndex, glModelviewMatrix] = PsychOpenHMDVRCore('GetEyePose', openhmdPtr, renderPass);
    Screen('SelectStereoDrawBuffer', window, eyeIndex);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |
| `renderPass` | 뷰 렌더 패스 번호 (`0`=첫 번째 패스, `1`=두 번째 패스) | 필수 |
| `eyePose`, `eyeIndex`, `glModelviewMatrix` *(반환)* | 눈 위치·회전 쿼터니언 `[posX, posY, posZ, rotX, rotY, rotZ, rotW]` / 눈 인덱스(`0`=좌, `1`=우) / OpenGL 모델뷰 행렬 | — |

## 주의할 점

- OpenHMD 라이브러리가 눈별 개별 예측 트래킹을 제공하지 않으므로 이 함수는 최적화된 예측 포즈를 제공하지 않으며 하위 호환용으로만 유지됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-GetEyePose](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetEyePose) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('GetTrackingState')](PsychOpenHMDVRCore-GetTrackingState.md)</sub>
