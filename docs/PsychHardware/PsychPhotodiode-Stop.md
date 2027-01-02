# PsychPhotodiode('Stop') — 캡처 멈추기

진행 중인 포토다이오드 오디오 신호 캡처를 가능한 한 빨리 중지합니다.

## 자주 쓰는 예시

```matlab
PsychPhotodiode('Stop', pdiode);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pdiode` | `PsychPhotodiode('Open')`으로 연 포토다이오드 핸들 | 필수 |

## 주의할 점

- `PsychPhotodiode('WaitSignal')`이 신호를 잡거나 타임아웃으로 끝나면 캡처가 자동으로 멈추므로, 중간에 대기를 취소할 때 주로 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPhotodiode](https://psychtoolbox.org/docs/PsychPhotodiode) · 확인: 2026-12-25 · 관련: [PsychPhotodiode](PsychPhotodiode.md), [PsychPhotodiode('Start')](PsychPhotodiode-Start.md), [PsychPhotodiode('Close')](PsychPhotodiode-Close.md)</sub>
