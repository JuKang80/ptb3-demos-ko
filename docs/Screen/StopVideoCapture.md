# Screen('StopVideoCapture') — 비디오 캡처 중지

> 📘 원문 번역본: [Screen('StopVideoCapture') — 원문 충실 번역](../../docs-full-ko/Screen/StopVideoCapture.md)

비디오 캡처 장치 `capturePtr`의 캡처를 중지하고, 실시간 동기화 유지나 내부 버퍼 부족으로 버려진 프레임 수 `droppedframes`를 반환합니다.

## 자주 쓰는 예시

```matlab
droppedFrames = Screen('StopVideoCapture', capturePtr);      % 캡처 중지 및 대기 중인 프레임 삭제
droppedFrames = Screen('StopVideoCapture', capturePtr, 0);   % 캡처 중지 후 미수신 대기 프레임 유지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `capturePtr` | 캡처를 중지할 비디오 캡처 장치 핸들 | 생략 불가 |
| `discardFrames` | `1`: 중지 시 아직 가져오지 않은 대기 프레임 모두 삭제, `0`: 다음 `StartVideoCapture` 호출 전까지 유지 | `1` |

## 주의할 점

- 캡처를 중지한 뒤에도 내부 버퍼에 남아 있는 프레임을 마저 가져오려면 `discardFrames`를 `0`으로 지정해 중지합니다.
- 반환값 `droppedframes`는 실시간 동기화 유지나 내부 버퍼 공간 부족 때문에 버퍼에서 버려진 총 프레임 수입니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-StopVideoCapture](https://psychtoolbox.org/docs/Screen-StopVideoCapture) · 확인: 2026-12-24 · 관련: [OpenVideoCapture](OpenVideoCapture.md), [CloseVideoCapture](CloseVideoCapture.md), [StartVideoCapture](StartVideoCapture.md), [GetCapturedImage](GetCapturedImage.md)</sub>
