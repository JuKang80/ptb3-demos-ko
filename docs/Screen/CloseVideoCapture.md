# Screen('CloseVideoCapture') — 비디오 캡처 장치 닫기

> 📘 원문 번역본: [Screen('CloseVideoCapture') — 원문 충실 번역](../../docs-full-ko/Screen/CloseVideoCapture.md)

`capturePtr`로 지정한 비디오 캡처 장치를 닫고 연결된 모든 리소스를 해제합니다.

## 자주 쓰는 예시

```matlab
Screen('StopVideoCapture', capturePtr);
Screen('CloseVideoCapture', capturePtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `capturePtr` | 닫고 리소스를 해제할 비디오 캡처 장치 핸들 | 생략 불가 |

## 주의할 점

- 사용을 마친 비디오 캡처 장치는 반드시 닫아 연결된 시스템 리소스를 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-CloseVideoCapture](https://psychtoolbox.org/docs/Screen-CloseVideoCapture) · 확인: 2026-12-24 · 관련: [OpenVideoCapture](OpenVideoCapture.md), [StartVideoCapture](StartVideoCapture.md), [StopVideoCapture](StopVideoCapture.md), [GetCapturedImage](GetCapturedImage.md)</sub>
