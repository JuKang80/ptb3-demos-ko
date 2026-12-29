# Screen('StartVideoCapture') — 비디오 캡처 시작

> 📘 원문 번역본: [Screen('StartVideoCapture') — 원문 충실 번역](../../docs-full-ko/Screen/StartVideoCapture.md)

비디오 캡처 장치 `capturePtr`의 캡처를 시작하고, 실제 동작 프레임 속도 `fps`와 캡처 시작 추정 시각 `starttime`을 반환합니다.

## 자주 쓰는 예시

```matlab
[actualFps, startTime] = Screen('StartVideoCapture', capturePtr, 30, 0);               % 30 Hz 녹화용 캡처 (프레임 유지)
[actualFps, startTime] = Screen('StartVideoCapture', capturePtr, realmax, 1);          % 최대 속도 + 최소 지연(실시간 처리)
[actualFps, startTime] = Screen('StartVideoCapture', capturePtr, 60, 0, startAtTime);  % 지정 시각에 캡처 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `capturePtr` | 캡처를 시작할 비디오 캡처 장치 핸들 | 생략 불가 |
| `captureRateFPS` | 요청할 캡처 속도(Hz); `realmax` 지정 시 현재 조건에서 장치가 지원하는 최대 속도 선택 시도 | `25` |
| `dropframes` | `0`: 내부 큐에 최대한 많은 프레임 유지(녹화용), `1`: 오래된 프레임을 버리고 항상 최신 프레임 반환(최소 지연 실시간 처리용) | `0` |
| `startAt` | 캡처를 시작할 목표 시스템 시각(초 단위, `GetSecs`·`Screen('Flip')` 기준) | 즉시 시작 |

## 주의할 점

- 일부 카메라는 극소수의 프레임 속도만 지원해 미지원 `captureRateFPS`를 요청하면 캡처 시작이 실패할 수 있으며, Apple iSight 같은 장치는 요청 속도를 무시하고 조명 조건 등에 따라 자체 속도로 동작합니다.
- `startAt`·`starttime`의 정밀한 소프트 동기화는 Linux + `libdc1394` + 전문가용 IIDC FireWire 카메라 조합에서 신뢰할 수 있으며, 일반 USB 웹캠·노트북 내장 카메라·타 OS에서는 지연 변동이 커 정확도를 보장하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-StartVideoCapture](https://psychtoolbox.org/docs/Screen-StartVideoCapture) · 확인: 2026-12-24 · 관련: [OpenVideoCapture](OpenVideoCapture.md), [CloseVideoCapture](CloseVideoCapture.md), [StopVideoCapture](StopVideoCapture.md), [GetCapturedImage](GetCapturedImage.md)</sub>
