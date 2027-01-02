# PsychPhotodiode('Close') — 오디오 장치 닫기

`PsychPhotodiode('Open')`으로 연 포토다이오드 녹음용 오디오 장치를 닫습니다.

## 자주 쓰는 예시

```matlab
PsychPhotodiode('Close', pdiode);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pdiode` | `PsychPhotodiode('Open')`으로 얻은 포토다이오드 핸들 | 필수 |

## 주의할 점

- 실험이 끝나거나 예외가 발생했을 때 오디오 장치를 점유한 채 남기지 않도록 `onCleanup`이나 `try-catch` 정리 블록에서 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPhotodiode](https://psychtoolbox.org/docs/PsychPhotodiode) · 확인: 2026-12-25 · 관련: [PsychPhotodiode](PsychPhotodiode.md), [PsychPhotodiode('Open')](PsychPhotodiode-Open.md), [PsychPhotodiode('Stop')](PsychPhotodiode-Stop.md)</sub>
