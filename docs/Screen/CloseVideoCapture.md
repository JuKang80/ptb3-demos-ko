# Screen('CloseVideoCapture')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-CloseVideoCapture
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('CloseVideoCapture')` 문서 전체 요약·재구성 (지정 비디오 캡처 장치 종료 및 관련 리소스 해제). 단, 캡처 진행 중 직접 호출 시 자동 중지 여부, 이미 닫힌 핸들 전달 시 동작, `Screen('CloseAll')`과의 연동 여부는 원문 미기재(`미확인`).

## 개요

`Screen('CloseVideoCapture')`는 `capturePtr`로 지정된 비디오 캡처 장치를 닫고, 원문 그대로 관련된 모든 리소스를 해제합니다(`"release all associated ressources"`).

```matlab
Screen('CloseVideoCapture', capturePtr);
```

- **[역주]** 원문에 `"ressources"`(`resources`의 오타)가 있습니다.

## 인자

- **`capturePtr`**: 닫고 리소스를 해제할 비디오 캡처 장치 핸들입니다.

## 원문 미확인 사항

- 캡처가 아직 중지되지 않은(`Screen('StopVideoCapture')` 미호출) 상태에서 `CloseVideoCapture`를 호출했을 때 자동으로 캡처를 중지하는지 여부: `미확인`
- 이미 닫혔거나 유효하지 않은 `capturePtr`를 전달했을 때의 오류 처리 및 `Screen('CloseAll')` 호출 시 비디오 캡처 장치 자동 해제 여부: `미확인`
- 반환값 존재 여부(공식 시그니처상 반환값 없음): `미확인`

## 관련 함수

- `CloseVideoCapture`, `StartVideoCapture`, `StopVideoCapture`, `GetCapturedImage`
  - **[역주]** 공식 원문 `See also` 목록에 자기 자신인 `CloseVideoCapture`가 함께 기재되어 있습니다.
