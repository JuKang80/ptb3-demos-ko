# DatapixxAudioKey('Close') — 오디오 서브시스템 닫기

진행 중인 오디오 수집 작업을 모두 중단하고 `DatapixxAudioKey` 오디오 서브시스템을 닫습니다.

## 자주 쓰는 예시

```matlab
DatapixxAudioKey('StopCapture');
DatapixxAudioKey('Close');   % 오디오 서브시스템 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실험 종료 시 `Open`과 짝지어 호출해 오디오 수집 자원을 정리합니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxAudioKey](https://psychtoolbox.org/docs/DatapixxAudioKey) · 확인: 2026-12-25 · 관련: [DatapixxAudioKey](DatapixxAudioKey.md), [DatapixxAudioKey('Open')](DatapixxAudioKey-Open.md), [DatapixxAudioKey('StopCapture')](DatapixxAudioKey-StopCapture.md)</sub>
