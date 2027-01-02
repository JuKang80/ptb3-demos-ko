# CV1Test — 포토미터를 이용한 HMD 타이밍 테스트

RTBox나 CRS Bits#의 TTL 입력에 연결한 포토다이오드·포토미터(예: ColorCal-II)를 사용해 VR HMD의 실제 시각 제시 타이밍과 타임스탬프 정확도를 검증하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
res = CV1Test(90, 0);  % 90프레임 대기 간격으로 HMD 타이밍 테스트 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `waitframes` | 측정 프레임 간 대기 프레임 수 | `90` |
| `useRTbox` | RTBox 트리거 입력 사용 여부(`1`=RTBox 사용, `0`=미사용) | `0` |

## 주의할 점

- 외부 포토다이오드·포토미터 장비를 RTBox 또는 CRS Bits#의 TTL 트리거 입력에 연결해야 실제 광학 제시 오차를 측정할 수 있습니다.
- Windows 독점 런타임(OculusVR, SteamVR)과 표준 런타임에서는 타임스탬프 정확도가 크게 떨어지며, 타임스탬프 확장을 지원하는 Linux + Mesa Vulkan + Monado metrics 모드 조합에서 1 ms 미만의 오차가 보고되었습니다.

---
<sub>출처: [psychtoolbox.org/docs/CV1Test](https://psychtoolbox.org/docs/CV1Test) · 확인: 2026-12-23 · 관련: [PsychVRToolbox](../PsychVRToolbox.md), [OculusVR](OculusVR.md), [PsychOculusVR1](PsychOculusVR1.md), [ColorCal2](../ColorCal2.md)</sub>
