# PsychPortAudio('Close') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-Close
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('Close') — 오디오 장치 닫기](../../docs/PsychSound/PsychPortAudio-Close.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
PsychPortAudio('Close' [, pahandle]);
```

PortAudio 오디오 장치를 닫습니다. 선택적 인자 `'pahandle'`은 닫을 장치의 핸들입니다. `pahandle`을 생략하면 열려 있는 모든 오디오 장치가 닫히고 드라이버가 종료됩니다.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), `GetDeviceSettings`
