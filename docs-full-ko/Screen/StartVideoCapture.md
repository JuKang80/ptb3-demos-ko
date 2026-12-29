# Screen('StartVideoCapture') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-StartVideoCapture
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('StartVideoCapture') — 비디오 캡처 시작](../../docs/Screen/StartVideoCapture.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[fps starttime] = Screen('StartVideoCapture', capturePtr [, captureRateFPS=25] [, dropframes=0] [, startAt]);
```

`'capturePtr'`로 지정된 비디오 캡처 장치를 시작합니다. `'captureRateFPS'`를 전달하면 장치에 해당 프레임 속도로 캡처하도록 요청합니다. 생략하면 25 Hz로 동작하도록 요청합니다. 실제 캡처 속도는 캡처 장치의 성능에 따라 요청한 속도와 다를 수 있습니다. IIDC-1394 비디오 캡처 엔진과 함께 사용하는 전문가용 FireWire 카메라의 경우, PTB는 요청한 값 이상이면서 가장 가까운 지원 프레임 속도를 선택하려고 시도합니다. GStreamer와 같은 다른 비디오 캡처 엔진에서는 카메라에 따라 결과가 달라집니다. 가장 가까운 지원 속도를 선택할 수도 있고, 지원하는 최대 프레임 속도를 선택할 수도 있습니다. 실제 캡처 속도는 반환 인자 `'fps'`로 반환됩니다. 특수 값 `realmax`를 전달하면 PTB는 주어진 비디오 해상도와 기타 설정에서 캡처 장치가 지원하는 가장 높은 프레임 속도를 선택하려고 시도합니다.

일부 캡처 장치는 소수의 프레임 속도만 지원하며, 사용자나 PTB가 대신 지원되지 않는 `'captureRateFPS'`를 요청할 경우 시작 자체가 완전히 실패할 수 있습니다. 일부 장치는 요청한 프레임 속도를 완전히 무시하고 자체적으로 정한 속도로 동작합니다(예: Apple의 iSight 카메라는 조명 조건에 따라 프레임 속도를 조절합니다). 프레임 속도 자동 선택이 완벽하지 않으므로 여기서는 어느 정도 시행착오를 거쳐 조정해야 할 수 있습니다.

`'dropframes'`를 전달하고 `1`로 설정하면 장치는 항상 가장 최근에 획득한 프레임을 전달하도록 요청받으며, 필요한 경우 이전에 캡처되었지만 아직 전달되지 않은 프레임을 버립니다. 기본값은 가능한 한 많은 프레임을 큐에 쌓아 두는 것입니다. 비디오 녹화를 하려면 기본값 `0`을 사용하는 것이 좋습니다. 반면 행동-지각 연구용 비디오 피드백이나 자체 저비용 아이트래커(eyetracker) 제작처럼 비디오 데이터의 대화형 실시간 처리를 수행하려면, 지연 시간(latency)을 최소화하기 위해 `dropframes=1`을 사용하는 것이 좋습니다.

`'startAt'`: 이 선택적 인자는 캡처를 실제로 시작할 목표 시각을 시스템 시각(초 단위, 예: `GetSecs()` 또는 `Screen('Flip')`이 반환하는 값)으로 지정합니다. Psychtoolbox는 해당 시점이 경과할 때까지 대기한 뒤 실제로 캡처 시작을 트리거합니다. 이는 캡처 시작을 외부 이벤트와 소프트웨어적으로 동기화(soft-synchronizing)하는 수단을 제공합니다. 선택적 반환값 `'starttime'`에는 비디오 캡처가 실제로 시작된 시점의 최선의 추정값(시스템 시각 기준)이 담깁니다. `'startAt'`과 `'starttime'`의 정확도는 운영체제와 캡처 장치에 크게 좌우됩니다. Linux에서 `dc1394` 캡처 엔진과 전문가급 IIDC 1394 FireWire 카메라를 사용할 때는 매우 정확한 것으로 간주됩니다. 다른 운영체제나 다른 하드웨어에서는 그러한 보장을 할 수 없습니다. 특히 일반 소비자용 DV 카메라, USB 기반 웹캠, 노트북 내장 카메라(iSight 등)는 지연 시간과 시작 타이밍이 매우 예측 불가능하고 가변적일 수 있습니다. 타이밍 정밀도가 정말로 필요하다면 전문가용 운영체제와 전문가용 장비를 선택하세요.

### 관련 항목 (See also)

[CloseVideoCapture](CloseVideoCapture.md), [StartVideoCapture](StartVideoCapture.md), [StopVideoCapture](StopVideoCapture.md), [GetCapturedImage](GetCapturedImage.md)
