# PsychOculusVRCore('GetEyePose') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetEyePose
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychOculusVRCore('GetEyePose') — 렌더 패스별 한쪽 눈 예측 포즈 조회](../../docs/PsychHardware/PsychOculusVRCore-GetEyePose.md)

---

##### Psychtoolbox > PsychOculusVRCore.{mex*} 하위 함수

```matlab
[eyePose, eyeIndex] = PsychOculusVRCore('GetEyePose', oculusPtr, renderPass);
```

Oculus 장치 `oculusPtr`에서 한쪽 눈의 현재 예측 포즈(pose) 벡터를 반환합니다.

- `renderPass`: 데이터를 제공할 뷰 렌더 패스(view render pass)입니다. `0` = 첫 번째 패스, `1` = 두 번째 패스.
- 첫 번째 반환값 `eyePose`는 요청한 `renderPass`에 해당하는 눈의 위치와 방향을 정의하는 벡터입니다. 즉, `eyePose = [posX, posY, posZ, rotX, rotY, rotZ, rotW]`입니다.
- 두 번째 반환값 `eyeIndex`는 뷰를 렌더링해야 할 눈의 인덱스입니다. 왼쪽 눈은 `0`, 오른쪽 눈은 `1`이며, 예를 들어 `Screen('SelectStereoDrawBuffer', window, eyeIndex);`와 같이 대상 렌더 뷰를 선택하는 데 사용할 수 있습니다.

어느 `eyeIndex`가 첫 번째 또는 두 번째 `renderPass`에 대응하는지, 즉 왼쪽 눈을 먼저 렌더링해야 하는지 오른쪽 눈을 먼저 렌더링해야 하는지는 HMD 디스플레이 패널의 시각적 스캔 순서(위에서 아래, 왼쪽에서 오른쪽, 또는 오른쪽에서 왼쪽)에 따라 달라집니다. 이 함수는 그에 맞게 최적화된 매핑을 제공합니다. 눈의 렌더링 설정 파라미터를 조회할 때 이 함수를 사용하면 사용자 코드가 다소 복잡해지는 대신 렌더링 정확도를 약간 높일 수 있습니다. 더 간단한 방법을 원한다면 이 함수를 생략하고 `StartRender` 메서드가 양쪽 눈 모두에 대해 제공하는 `eyePose`를 그대로 사용하면 됩니다.

### 관련 항목

`StartRender`
