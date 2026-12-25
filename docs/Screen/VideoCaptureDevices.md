# Screen('VideoCaptureDevices')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-VideoCaptureDevices
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('VideoCaptureDevices')` 문서 전체 요약·재구성 (함수 시그니처, `engineId` 생략 시 기본 엔진 열거, 반환 구조체 배열의 엔진별 필드 특성 및 공통 `DeviceIndex`와 `Screen('OpenVideoCapture')` 연계, 미감지 시 빈 배열 반환). 단, 지원 `engineId` 번호 목록·플랫폼별 기본 엔진 ID, `DeviceIndex` 외 엔진별 구조체 필드명, 유효하지 않은 `engineId` 입력 시 동작은 원문 미기재(`미확인`).

## 개요

`Screen('VideoCaptureDevices')`는 지정한 비디오 캡처 엔진(또는 기본 엔진)에서 사용 가능한 모든 비디오 장치를 열거(enumerate)하는 함수입니다.

```matlab
devices = Screen('VideoCaptureDevices' [, engineId]);
```

- 사용 가능한 비디오 장치마다 하나의 요소(슬롯)를 갖는 **구조체 배열(`struct array`)** `devices`를 반환합니다.
- 감지된 비디오 캡처 장치가 없으면 **빈 배열**을 반환할 수 있습니다.

## 인자 및 반환값

| 항목 | 구분 / 기본값 | 설명 |
|---|---|---|
| `engineId` | 입력 (선택, 기본값: 시스템 기본 비디오 캡처 엔진 — 구체적 숫자값 `미확인`) | 장치를 열거할 비디오 캡처 엔진 ID |
| `devices` | 반환값 | 장치별 구조체 배열. 감지된 장치가 없으면 빈 배열 반환 가능 |

- **반환 구조체 필드**:
  - 각 구조체의 필드는 선택된 비디오 캡처 엔진에 따라 달라집니다(engine-specific).
  - 단, **`DeviceIndex`** 필드는 공통적으로 제공되며, 이 값을 `Screen('OpenVideoCapture', windowPtr, deviceIndex, ...)`의 `deviceIndex` 인자로 넘겨 해당 슬롯에 대응하는 비디오 장치를 선택할 수 있습니다.

## 원문 표기·서식 참고

- **[역주]** 원문 하단 `"###See also:"`에서 `#` 뒤 공백이 누락되어 Markdown 제목이 렌더링되지 않고 원문 그대로 노출되어 있습니다. 또한 본문에서 직접 연계 호출 대상으로 안내한 `OpenVideoCapture`가 `See also` 목록에서는 빠져 있습니다.

## 원문 미확인 사항

- `engineId`로 지정 가능한 비디오 캡처 엔진 ID 목록 및 플랫폼별 기본 엔진 ID 수치: `미확인`
- `DeviceIndex` 외에 각 캡처 엔진별로 반환 구조체에 포함되는 세부 필드명과 자료형: `미확인`
- 존재하지 않거나 지원되지 않는 `engineId`를 전달했을 때의 동작(빈 배열 반환 vs 오류 발생): `미확인`

## 관련 함수

- `CloseVideoCapture`, `StartVideoCapture`, `StopVideoCapture`, `GetCapturedImage` (본문 언급: `OpenVideoCapture`)
