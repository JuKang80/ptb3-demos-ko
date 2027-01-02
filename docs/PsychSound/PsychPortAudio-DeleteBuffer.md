# PsychPortAudio('DeleteBuffer') — 동적 오디오 재생 버퍼 삭제

> 📘 원문 번역본: [PsychPortAudio('DeleteBuffer') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-DeleteBuffer.md)

`CreateBuffer`로 만든 기존 동적 오디오 재생 버퍼를 삭제합니다. `bufferhandle`을 생략하면 생성된 모든 동적 버퍼를 한꺼번에 삭제합니다.

## 자주 쓰는 예시

```matlab
result = PsychPortAudio('DeleteBuffer', bufferHandle, 1); % 사용 중이면 안전할 때까지 대기 후 삭제
result = PsychPortAudio('DeleteBuffer');                  % 모든 동적 버퍼 삭제
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `bufferhandle` | 삭제할 동적 오디오 버퍼 핸들 | 모든 동적 버퍼 삭제 |
| `waitmode` | 버퍼가 활성 스케줄에서 사용 중일 때의 동작 (`0`: 삭제하지 않고 즉시 반환, `1`: 안전하게 삭제 가능할 때까지 대기) | `0` |

## 주의할 점

- 활성 오디오 장치의 재생 스케줄에 포함된 버퍼를 확실히 정리하려면 `waitmode`를 `1`로 지정하거나 스케줄 재생을 먼저 멈춘 뒤 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-DeleteBuffer](https://psychtoolbox.org/docs/PsychPortAudio-DeleteBuffer) · 확인: 2026-12-23 · 관련: [CreateBuffer](PsychPortAudio-CreateBuffer.md), [Open](PsychPortAudio-Open.md), [FillBuffer](PsychPortAudio-FillBuffer.md), [GetStatus](PsychPortAudio-GetStatus.md)</sub>
