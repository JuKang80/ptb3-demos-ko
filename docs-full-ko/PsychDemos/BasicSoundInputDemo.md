# BasicSoundInputDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BasicSoundInputDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BasicSoundInputDemo — PsychPortAudio 오디오 녹음 기본 데모](../../docs/PsychDemos/BasicSoundInputDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
BasicSoundInputDemo([wavfilename][, voicetrigger=0][, maxsecs=inf][, device][, reqlatencyclass][, channels=2])
```

새로운 Psychtoolbox 사운드 드라이버 `PsychPortAudio()`를 이용한 오디오 캡처/녹음의 아주 기본적인 사용법을 시연합니다.

기본 녹음 장치에서 소리를 캡처하며, 선택적으로 녹음 시작 전에 진폭이 일정 임곗값(threshold level)을 초과할 때까지 대기할 수 있습니다. 녹음 세션이 끝나면 녹음된 소리를 기본 출력 장치를 통해 재생합니다. 캡처 중에는 캡처된 소리의 파형(waveform) 데이터도 MATLAB Figure 창에 플롯됩니다.

이 데모는 일반 동작 모드만 보여 주며 저지연(low-latency) 모드는 다루지 않습니다. 저지연 및 고정밀 타이밍 출력을 위한 추가 데모와 테스트는 곧 제공될 예정입니다. 저지연이 필요하다면 `help InitializePsychSound`를 주의 깊게 읽거나 포럼에 문의하십시오.

### 선택 인자 (Optional arguments)

- `wavfilename`: 녹음된 소리를 저장할 `.wav` 사운드 파일 이름입니다. 생략하면 소리를 파일시스템에 저장하지 않습니다.
- `voicetrigger`: 0이 아닌 임곗값으로 설정하면 드라이버가 오디오 데이터 캡처를 시작하기 전에 소리 신호가 지정한 `voicetrigger` 임곗값 수준을 초과할 때까지 대기합니다.
- `maxsecs`: 소리를 캡처할 최대 시간(초)입니다. 기본값은 무한대(`inf`)이며, 키가 눌릴 때까지 소리를 녹음합니다.
- `device`: 사용할 오디오 카드의 장치 인덱스입니다. 생략하면 자동으로 선택됩니다.
- `reqlatencyclass`: 오디오 캡처용 `reqlatencyclass` 매개변수를 재정의합니다. 생략하면 저지연 및 고정밀 타이밍을 위한 표준 `[]`가 기본값으로 사용됩니다.
- `channels`: 사용할 입력 및 출력 채널 수입니다. 기본값은 `2`입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/BasicSoundInputDemo.m`
