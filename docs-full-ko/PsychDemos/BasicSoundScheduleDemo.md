# BasicSoundScheduleDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BasicSoundScheduleDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BasicSoundScheduleDemo — 오디오 스케줄·사전 버퍼 기본 데모](../../docs/PsychDemos/BasicSoundScheduleDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
BasicSoundScheduleDemo([wavfilenames][, device])
```

### 이 데모는 두 가지를 보여 줍니다

- `PsychPortAudio`에서 오디오 스케줄(audio schedules)을 사용하여 재생할 여러 소리의 순서를 사전에 프로그래밍하는 방법과, 재생 도중에 동적으로 새 소리를 스케줄에 추가하는 방법을 보여 줍니다. 이는 iTunes나 iPod 같은 일반 오디오 플레이어 앱의 "재생목록(playlists)"과 유사합니다.
- 세션 시작 전에 미리 채워 둔(prefilled) 다수의 오디오 버퍼를 생성하고 사용하는 방법을 보여 줍니다. 이 방식을 사용하면 실험 시작 전에 필요한 모든 소리를 빠른 재생과 낮은 메모리 사용량에 최적화된 형식으로 메모리에 미리 불러둘 수 있습니다. 이는 시각 영역에서 `Screen()`의 텍스처(textures)나 오프스크린 창(offscreen windows) 개념과 유사합니다.

### 선택 인자 (Optional arguments)

- `wavfilenames`: 불러와 재생할 `.wav` 사운드 파일 이름 또는 여러 파일 이름이 담긴 셀 배열(cell array)입니다. 생략하면 Psychtoolbox에 기본 제공되는 사운드 파일들이 로드됩니다.
- `device`: 사용할 사운드 카드의 장치 인덱스입니다.

이 데모는 먼저 모든 사운드 파일을 불러와 가능하면 동일한 샘플링 속도(sampling rate)로 리샘플링합니다. 그다음 각 파일의 처음 1초를 재생합니다. 이어서 대화형 모드로 진입하여, `F1`~`F10` 키나 아무 알파벳 키를 눌러 재생할 특정 파일을 선택할 수 있습니다. 그 밖의 다른 키를 누르면 대화형 루프가 종료됩니다. 대화형 루프가 끝난 뒤에는 사운드 파일의 일부를 다른 방식으로 약 2회 반복 재생하고 데모를 종료합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/BasicSoundScheduleDemo.m`
