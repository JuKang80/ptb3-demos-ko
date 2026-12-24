# Screen('StartVideoCapture')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-StartVideoCapture
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('StartVideoCapture')` 문서 전체 요약·재구성 (비디오 캡처 시작, `captureRateFPS` 요청 속도 및 `realmax` 최대 속도 선택, `dropframes` 큐잉·저지연 모드, `startAt`·`starttime` 소프트 동기화 및 OS·하드웨어별 타이밍 한계). 단, `startAt` 생략 시 명시적 수치 기본값과 과거 시각 전달 시 동작, `dropframes`의 `0`·`1` 외 값 처리 규칙은 원문 미기재(`미확인`).

## 개요

`Screen('StartVideoCapture')`는 `capturePtr`로 지정된 비디오 캡처 장치의 캡처를 시작하고, 실제 동작 프레임 속도 `fps`와 캡처 시작 추정 시각 `starttime`을 반환합니다.

```matlab
[fps starttime] = Screen('StartVideoCapture', capturePtr [, captureRateFPS=25] [, dropframes=0] [, startAt]);
```

## 주요 인자

### 1. `capturePtr`
- 캡처를 시작할 비디오 캡처 장치 핸들입니다.

### 2. `captureRateFPS` (기본값 `25`)
- 장치에 요청할 캡처 속도(Hz)를 지정합니다. 생략하면 `25` Hz로 요청합니다.
- 실제 캡처 속도는 장치 성능에 따라 요청값과 다를 수 있으며, 실제 적용된 속도가 첫 번째 반환값 `fps`로 돌아옵니다.
- **캡처 엔진별 선택 방식**:
  - **IIDC-1394 비디오 캡처 엔진 + 전문가용 FireWire 카메라**: 요청한 속도 이상이면서 장치가 지원하는 가장 가까운 프레임 속도를 선택하려고 시도합니다.
  - **기타 엔진(예: 원문 표기 `[GStreamer](GStreamer)`)**: 카메라에 따라 다르며, 가장 가까운 지원 속도나 최대 지원 프레임 속도를 선택할 수 있습니다.
    - **[역주]** 원문 웹 페이지에 마크다운 링크 구문 `"[GStreamer](GStreamer)"`가 렌더링되지 않고 원문 텍스트로 그대로 노출되어 있습니다.
- **특수값 `realmax`**: 현재 설정된 비디오 해상도와 기타 조건에서 캡처 장치가 지원하는 가장 높은 프레임 속도를 선택하도록 시도합니다.
- **장치 호환성 주의**:
  - 원문 그대로 일부 장치는 극소수의 프레임 속도만 지원하므로 지원되지 않는 `captureRateFPS`를 요청하면(`"request a unsupported 'captureRateFPS'"`) 캡처 시작 자체가 완전히 실패할 수 있습니다.
  - 원문 그대로 Apple의 iSight 카메라(`"Apples iSight cameras"`)처럼 요청한 프레임 속도를 완전히 무시하고 조명 조건 등에 따라 자체 속도로 동작하는 장치도 있습니다. 프레임 속도 자동 선택은 완벽하지 않으므로 환경에 맞게 시험 조정이 필요할 수 있습니다.
  - **[역주]** 원문에 부정관사 오류 `"a unsupported"`(`an unsupported`가 맞음)와 소유격 아포스트로피 누락 `"Apples iSight cameras"`(`Apple's`)가 있습니다.

### 3. `dropframes` (기본값 `0`)
| 값 | 동작 및 권장 용도 |
|---|---|
| `0` (기본값) | 가능한 한 많은 프레임을 내부 큐에 쌓아 둡니다. **비디오 녹화(video recordings)** 목적에 적합합니다. |
| `1` | 이전에 캡처되었으나 아직 전달되지 않은 프레임을 필요시 버리고, 항상 가장 최근에 획득한 프레임을 전달합니다. 원문 그대로 행동-지각 연구용 비디오 피드백이나 저비용 자체 시선 추적기(eyetracker) 제작(`"e.g, video feedback..."`)처럼 **최소 지연 시간(lowest possible latency)**이 필요한 실시간 상호작용 영상 처리에 적합합니다. |

- **[역주]** 원문에 `"e.g,"`로 두 번째 마침표가 빠져 있습니다(`e.g.,`가 표준 표기).

### 4. `startAt` (선택)
- 캡처를 실제로 시작할 목표 시스템 시각(초 단위, 예: `GetSecs()` 또는 `Screen('Flip')` 반환값)을 지정합니다.
- Psychtoolbox는 지정한 시각이 지날 때까지 대기한 뒤 실제 캡처 시작을 트리거하며, 이를 통해 외부 이벤트와 캡처 시작을 소프트 동기화(soft-synchronizing)할 수 있습니다.

## 반환값 및 타이밍 정확도

- **`fps`**: 실제 적용된 캡처 프레임 속도.
- **`starttime`** (선택): 비디오 캡처가 실제로 시작된 시점의 최선 추정 시스템 시각.
- **OS·하드웨어별 정확도 한계**:
  - `startAt`과 `starttime`의 정확도는 운영체제와 캡처 장치에 크게 좌우됩니다.
  - **Linux + `dc1394` 캡처 엔진 + 전문가급 IIDC 1394 FireWire 카메라** 조합에서는 매우 정확한 것으로 간주됩니다.
  - 원문 그대로 다른 운영체제나 일반 소비자용 DV 카메라, USB 웹캠, 노트북 내장 카메라(`"built in cameras in Laptops (iSight et al.)"`) 등에서는 정확도를 보장할 수 없으며 지연과 시작 타이밍이 예측하기 어렵고 변동이 큽니다. 정밀한 타이밍이 필요하다면 전문가용 OS와 장비를 사용해야 합니다.
  - **[역주]** 원문에 하이픈이 빠진 `"built in"`(`built-in`)과 일반 명사 대문자 `"Laptops"`(`laptops`) 표기가 있습니다.

## 원문 미확인 사항

- `startAt` 생략 시 명시적 숫자 기본값(문맥상 즉시 시작이나 원문 미기재): `미확인`
- `startAt`에 이미 지난 과거 시각 또는 `0`을 전달했을 때의 구체적 동작: `미확인`
- `dropframes`에 `0`, `1` 이외의 값을 전달했을 때의 동작: `미확인`
- `captureRateFPS`에 음수 또는 `0`을 전달했을 때의 동작 및 반환값 `fps`의 정확한 자료형: `미확인`

## 관련 함수

- `CloseVideoCapture`, `StartVideoCapture`, `StopVideoCapture`, `GetCapturedImage`
  - **[역주]** 공식 원문 `See also` 목록에 자기 자신인 `StartVideoCapture`가 함께 기재되어 있습니다.
