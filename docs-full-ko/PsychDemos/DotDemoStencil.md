# DotDemoStencil — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DotDemoStencil
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DotDemoStencil — 스텐실 버퍼를 적용한 점 움직임 데모](../../docs/PsychDemos/DotDemoStencil.md)

---

##### > Psychtoolbox > PsychDemos

`SCREEN('DrawDots')` 하위 함수를 사용한 점 움직임(dot motion) 데모입니다.

### 사용법 (Usage)

```matlab
DotDemoStencil([showSprites = 0][, waitframes = 1]);
```

선택 매개변수 `showSprites`를 0이 아닌 값으로 설정하면 점 대신 작은 스마일리(smiley) 텍스처를 그려 스프라이트 그리기(sprite-drawing)를 시연합니다. `0`으로 설정하거나 생략하면 점을 그립니다.

- `waitframes`: 점 영역(dot field)을 갱신하기 전에 각 이미지를 표시할 비디오 주사 간격(video refresh intervals) 횟수입니다. 생략하면 기본값은 `1`입니다.

아무 키나 누르거나 마우스 버튼을 클릭하면 데모를 종료할 수 있습니다. 또한 1,000회 다시 그린 후에는 자동으로 종료됩니다.

데모 코드 상단에는 원할 경우 조정하고 조작할 수 있는 수많은 매개변수가 들어 있습니다.

**참고(Note):** 일부 MacOS/X 버전에는 운영체제 버그로 인해 점 그리기에 결함이 있습니다. 이러한 시스템(예: NVidia Geforce-7xxx 하드웨어가 탑재된 OS/X 10.6.3)을 사용 중이라면 우회 방법을 확인하기 위해 `help ScreenDrawDots`를 읽어 보십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DotDemoStencil.m`
