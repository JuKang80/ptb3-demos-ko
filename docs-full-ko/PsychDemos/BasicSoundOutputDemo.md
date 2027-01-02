# BasicSoundOutputDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BasicSoundOutputDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BasicSoundOutputDemo — PsychPortAudio 소리 재생 기본 데모](../../docs/PsychDemos/BasicSoundOutputDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
BasicSoundOutputDemo([repetitions=0][, wavfilename][, device])
```

Psychtoolbox 사운드 출력 드라이버 `PsychPortAudio()`의 아주 기본적인 사용법을 시연합니다. `PsychPortAudio`는 구형 Psychtoolbox의 `SND()` 함수와 `sound()`, `soundsc()`, `wavplay()`, `audioplayer()` 등 MATLAB의 다른 사운드 출력 수단을 대체하는 더 우수하고 안정적이며 정확한 드라이버입니다.

이 데모는 일반 동작 모드만 시연하며 저지연(low-latency) 모드는 다루지 않습니다. 저지연 및 고정밀 타이밍 출력은 다른 데모와 테스트에서 다룹니다. 저지연이 필요하다면 `help InitializePsychSound`를 주의 깊게 읽거나 포럼에 문의하십시오. 저지연 모드 테스트에 따르면 일부 사운드 카드에서 Linux, OSX, Windows 모두 1밀리초 미만(sub-millisecond)의 정확한 사운드 시작 시점과 10밀리초 미만의 지연 시간(latency)을 달성할 수 있습니다.

### 선택 인자 (Optional arguments)

- `repetitions`: 소리 반복 재생 횟수입니다. `0` = 무한 반복(키 입력으로 중단할 때까지), `1` = 1회 재생, `2` = 2회 재생 등.
- `wavfilename`: 불러와 재생할 `.wav` 사운드 파일 이름입니다. 지정하지 않으면 MATLAB에 포함된 익숙한 `handel.mat` 파일이 사용됩니다.
- `device`: 사용할 사운드 카드의 장치 인덱스입니다.

이 데모는 사운드 파일을 불러와 재생하고, 중지를 위한 키 입력을 기다린 뒤 종료합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/BasicSoundOutputDemo.m`
