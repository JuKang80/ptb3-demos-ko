# PsychPortAudio('DeleteBuffer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-DeleteBuffer
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('DeleteBuffer') — 동적 오디오 재생 버퍼 삭제](../../docs/PsychSound/PsychPortAudio-DeleteBuffer.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
result = PsychPortAudio('DeleteBuffer'[, bufferhandle] [, waitmode]);
```

기존 동적 오디오 데이터 재생 버퍼를 삭제합니다.

`'bufferhandle'`은 삭제할 버퍼의 핸들입니다. 생략하면 모든 버퍼가 삭제됩니다. `'waitmode'`는 현재 사용 중인 버퍼(즉, 활성 오디오 장치의 오디오 재생 스케줄에 포함되어 있는 버퍼)를 삭제하려 할 때의 동작을 정의합니다. 기본값 `0`은 버퍼를 삭제하지 않고 그대로 반환합니다. `1`로 설정하면 버퍼를 안전하게 삭제할 수 있을 때까지 대기합니다.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), [FillBuffer](PsychPortAudio-FillBuffer.md), [GetStatus](PsychPortAudio-GetStatus.md)
