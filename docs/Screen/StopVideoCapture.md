# Screen('StopVideoCapture')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-StopVideoCapture
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('StopVideoCapture')` 문서 전체 요약·재구성 (비디오 캡처 중지, `droppedframes` 반환값, `discardFrames` 플래그에 따른 대기 프레임 유지·삭제 동작). 단, 이미 중지된 장치에 중복 호출할 때의 동작과 `discardFrames`의 `0`·`1` 외 값 처리 규칙은 원문 미기재(`미확인`).

## 개요

`Screen('StopVideoCapture')`는 `capturePtr`로 지정한 비디오 캡처 장치의 캡처를 중지하고, 실시간 동기화 유지나 내부 버퍼 공간 부족으로 내부 버퍼에서 버려진 프레임 수 `droppedframes`를 반환합니다.

```matlab
droppedframes = Screen('StopVideoCapture', capturePtr [, discardFrames=1]);
```

## 인자 및 반환값

### 인자
- **`capturePtr`**: 캡처를 중지할 비디오 캡처 장치 핸들입니다.
- **`discardFrames`** (선택, 기본값 `1`): 캡처 중지 시점에 아직 가져오지 않은(fetched) 대기 프레임의 처리 방식을 결정합니다.

| 값 | 동작 |
|---|---|
| `1` (기본값) | 캡처를 중지할 때 대기 중인 모든 프레임을 삭제합니다. |
| `0` | 캡처되었으나 아직 가져오지 않은 비디오 이미지를 삭제하지 않고, 원문 그대로 다음 `StartVideoCapture` 호출 시까지 유지하여(`"retained until next time 'StartVideoCapture' is called. This allows to fetch them after capture has been stopped."`) 캡처가 중지된 뒤에도 남은 프레임을 가져올 수 있게 합니다. |

- **[역주]** 원문에 관사가 빠진 `"until next time"`(`until the next time`)과 목적어 없는 `"allows to fetch"`(`allows you to fetch` / `allows fetching`) 구문이 사용되었습니다.

### 반환값
- **`droppedframes`**: 실시간 동기화를 유지하거나 내부 버퍼 공간이 부족해 내부 버퍼에서 버려야 했던 캡처 프레임의 총개수입니다.

## 원문 미확인 사항

- 이미 캡처가 중지된 `capturePtr`에 대해 `StopVideoCapture`를 다시 호출했을 때의 동작 및 반환값: `미확인`
- `discardFrames`에 `0`과 `1` 외의 값을 전달했을 때의 동작: `미확인`
- `discardFrames = 0`으로 보류된 프레임을 중지 후 가져올 때 구체적으로 호출할 함수(문맥상 `Screen('GetCapturedImage')`이나 본 페이지 본문에는 미명시): `미확인`

## 관련 함수

- `CloseVideoCapture`, `StartVideoCapture`, `StopVideoCapture`, `GetCapturedImage`
  - **[역주]** 공식 원문 `See also` 목록에 자기 자신인 `StopVideoCapture`가 함께 기재되어 있습니다.
