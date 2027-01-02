# DatapixxAudioKey('StopCapture') — 오디오 캡처 중지

실행 중인 `DatapixxAudioKey` 오디오 캡처를 가능한 한 즉시 중지합니다.

## 자주 쓰는 예시

```matlab
DatapixxAudioKey('CaptureNow', 10);
WaitSecs(1.0);
DatapixxAudioKey('StopCapture');   % 진행 중인 캡처 즉시 중지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- `GetResponse`의 `stopCapture` 인자를 `1`로 설정해 데이터 조회와 동시에 캡처를 멈출 수도 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxAudioKey](https://psychtoolbox.org/docs/DatapixxAudioKey) · 확인: 2026-12-25 · 관련: [DatapixxAudioKey](DatapixxAudioKey.md), [DatapixxAudioKey('CaptureNow')](DatapixxAudioKey-CaptureNow.md), [DatapixxAudioKey('GetResponse')](DatapixxAudioKey-GetResponse.md), [DatapixxAudioKey('Close')](DatapixxAudioKey-Close.md)</sub>
