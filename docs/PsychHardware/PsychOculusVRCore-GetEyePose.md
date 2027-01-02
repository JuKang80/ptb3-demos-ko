# PsychOculusVRCore('GetEyePose') — 렌더 패스별 한쪽 눈 예측 포즈 조회

> 📘 원문 번역본: [PsychOculusVRCore('GetEyePose') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-GetEyePose.md)

지정한 렌더 패스(`0` 또는 `1`)에 해당하는 한쪽 눈의 예측 포즈 벡터와 렌더링 대상 눈 인덱스를 반환합니다.

## 자주 쓰는 예시

```matlab
for renderPass = 0:1
    [eyePose, eyeIndex] = PsychOculusVRCore('GetEyePose', oculusPtr, renderPass);
    Screen('SelectStereoDrawBuffer', window, eyeIndex);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `renderPass` | 뷰 렌더 패스 번호 (`0`=첫 번째 패스, `1`=두 번째 패스) | 필수 |
| `eyePose` *(반환)* | 눈 위치·방향 7요소 벡터 `[posX, posY, posZ, rotX, rotY, rotZ, rotW]` | — |
| `eyeIndex` *(반환)* | 렌더링할 눈 인덱스 (`0`=왼쪽 눈, `1`=오른쪽 눈) | — |

## 주의할 점

- HMD 디스플레이의 스캔아웃 방향에 따라 어느 눈을 먼저 그릴지 최적 순서를 자동 결정하므로 `eyeIndex`를 `Screen('SelectStereoDrawBuffer')`에 그대로 전달합니다.
- 더 단순한 코드가 필요하면 이 호출을 생략하고 `StartRender`가 반환하는 양안 포즈를 바로 사용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-GetEyePose](https://psychtoolbox.org/docs/PsychOculusVRCore-GetEyePose) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('StartRender')](PsychOculusVRCore-StartRender.md)</sub>
