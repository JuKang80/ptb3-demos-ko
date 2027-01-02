# PsychPortAudio('Close') — 오디오 장치 닫기

> 📘 원문 번역본: [PsychPortAudio('Close') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-Close.md)

열려 있는 PortAudio 오디오 장치를 닫습니다. 핸들을 생략하면 열려 있는 모든 오디오 장치를 닫고 드라이버를 종료합니다.

## 자주 쓰는 예시

```matlab
PsychPortAudio('Close', pahandle); % 특정 오디오 장치만 닫기
PsychPortAudio('Close');           % 모든 오디오 장치 닫고 드라이버 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 닫을 오디오 장치 핸들 (`PsychPortAudio('Open')`으로 생성) | 모든 오디오 장치를 닫고 드라이버 종료 |

## 주의할 점

- 여러 오디오 장치를 함께 여는 실험에서는 종료나 예외 처리 시 특정 `pahandle`만 닫아야 다른 장치에 영향을 주지 않습니다. 드라이버 전체를 완전히 정리할 때만 인자 없이 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-Close](https://psychtoolbox.org/docs/PsychPortAudio-Close) · 확인: 2026-12-22 · 관련: [Open](PsychPortAudio-Open.md), [OpenSlave](PsychPortAudio-OpenSlave.md), [Stop](PsychPortAudio-Stop.md), [GetOpenDeviceCount](PsychPortAudio-GetOpenDeviceCount.md)</sub>
