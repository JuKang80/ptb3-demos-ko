# EyeLink_GCFastSamples — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EyeLink_GCFastSamples
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EyeLink_GCFastSamples — 빠른 온라인 시선 샘플 데모](../../docs/PsychHardware/EyeLink_GCFastSamples.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkDemos > SR-ResearchDemos > GazeContingent > GCFastSamples

빠른 온라인 Sample을 가져오는 방법을 보여주는 간단한 EyeLink 시선 연동(gaze-contingent) 데모입니다.
각 시행(trial)에서는 이미지가 제시되며, 그 위에 빨간색 시선 연동 점(dot)이 겹쳐 표시됩니다.
이 점의 위치는 실시간(온라인)으로 가져온 최신 시선(Gaze) Sample의 x, y 좌표를 기반으로 실시간으로 갱신됩니다.
각 시행은 스페이스바를 누르면 종료됩니다.

### 사용법

```matlab
Eyelink_GCfastSamples(screenNumber)
```

`screenNumber`는 `PsychImaging('OpenWindow', ...)`에 특정 값을 전달하는 데 사용할 수 있는 선택적 매개변수입니다.
`screenNumber`를 지정하지 않거나 `isempty(screenNumber)`인 경우, 기본값으로 다음 값이 사용됩니다.

```matlab
screenNumber = max(Screen('Screens'));
```

이 데모는 링크(link)를 통해 온라인으로 새로운 Sample을 사용할 수 있는지 확인합니다. 이는 가장 최근의 Sample이며, 버퍼링된 데이터보다 빠릅니다.
이는 C API의 `eyeLink_newest_float_sample()`에 해당합니다. 자세한 내용은 EyeLink Programmers Guide 매뉴얼 > Function Lists > Message and Command Sending/Receiving > Functions를 참조하십시오.
이를 통해 다음과 같은 Sample 속성에 접근할 수 있습니다.

- `time`: Sample 시간
- `type`: `SAMPLE=200`
- `gx`: `[왼쪽 시선 x, 오른쪽 시선 x]`
- `gy`: `[왼쪽 시선 y, 오른쪽 시선 y]`
- `pa`: `[왼쪽 눈 동공 크기, 오른쪽 눈 동공 크기]`
- `rx`: x `'pixel per degree'` 값
- `ry`: y `'pixel per degree'` 값
- `buttons`: 버튼 상태 및 변경 사항
- `hdata`: 8개 필드로 이루어진 목록을 포함합니다. 처음 4개 값만 중요합니다: `[미보정 타깃 스티커 x, 미보정 타깃 스티커 y, 타깃 스티커 거리(mm), 타깃 플래그]`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkDemos/SR-ResearchDemos/GazeContingent/GCFastSamples/EyeLink_GCFastSamples.m`
