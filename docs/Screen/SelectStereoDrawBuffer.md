# Screen('SelectStereoDrawBuffer')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-SelectStereoDrawBuffer
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('SelectStereoDrawBuffer')` 문서 전체 요약·재구성 (스테레오 그리기 버퍼 선택·조회, `Flip` 및 오프스크린 창 그리기 후 재호출 의무, 프레임 순차 스테레오의 `param1` 자극 시작 시점 제어, 이미징 파이프라인 권장 사항). 단, 모노 모드·조회 전용 호출의 반환값과 다른 스테레오 모드의 `param1` 의미는 원문 미기재(`미확인`).

## 개요

`Screen('SelectStereoDrawBuffer')`는 스테레오 표시 모드(stereo display mode)에서 이후 그리기 명령이 출력될 대상 버퍼를 선택하고, 원문 그대로 현재 또는 이전 버퍼 선택 상태를 `currentbuffer`로 반환합니다(`and or return the current/old buffer selection`). 이 함수는 **스테레오 모드에서만 동작**하며, 모노(mono) 모드에서는 아무 작업도 수행하지 않습니다.

```matlab
currentbuffer = Screen('SelectStereoDrawBuffer', windowPtr [, bufferid] [, param1]);
```

- **[역주]** 원문에 `"and or"`로 표기되어 있으며 일반적인 표기는 `"and/or"`입니다.

## 주요 인자 및 호출 규칙

- **`windowPtr`**: 스테레오 **온스크린 창**의 핸들입니다.
- **`bufferid`** *(선택)*: 그리기 대상 눈 버퍼를 선택합니다.
  - `0`: 좌안(left-eye) 버퍼 선택
  - `1`: 우안(right-eye) 버퍼 선택
- **반복 호출 필수**: 매 `Screen('Flip')` 호출 이후나 오프스크린 창에 그린 이후에는 이 명령을 **다시 호출**해 그리기 버퍼 선택을 재설정해야 합니다. 그렇지 않으면 그리기 결과가 정의되지 않으며 의도와 다르게 표시될 가능성이 매우 높습니다.
- **`param1`** *(선택)*: 원문 그대로 활성화된 스테레오 모드에 따라 의미가 달라지는 선택 인자입니다(`"param1" (optional) a parameter whose meaning depends on ...`).
  - **[역주]** 원문 문장에 동사(`is`)가 빠져 있습니다(`"param1" (optional) is a parameter ...`).
  - **프레임 순차 스테레오(`stereoModes` `1` 및 `11`)**: **자극 시작 시점**이 짝수 비디오 주사 주기(`0`)에 일어나야 할지, 홀수 주사 주기(`1`)에 일어나야 할지를 선택합니다. 짝수·홀수 주기는 좌안 또는 우안 뷰에 대응하므로, **자극 시작 시점**을 좌안과 우안 중 어느 쪽에 맞출지 지정할 수 있습니다.
  - **[역주]** 원문에서 `"allows to select"`, `"allows to choose"`, `"allows to parameterize"`처럼 `allow + to부정사` 구문이 반복 사용되는데, 표준 영어 어법으로는 `allows you to ...` 또는 `allows selecting/choosing/parameterizing`이 자연스럽습니다. 또한 `stereoModes`는 인자명 스타일을 그대로 복수형으로 쓴 표기입니다.

## 이미징 파이프라인 권장 사항

- 스테레오 표시 모드를 사용할 때는 **이미징 파이프라인(imaging pipeline)**을 함께 활성화하는 것이 권장됩니다.
- 원문 그대로 아주 오래된 하드웨어(대략 `2007`년 이전, `roughly pre 2007`)에서는 이미징 파이프라인이 동작하지 않지만, 특히 저수준 OpenGL로 실제 3D 렌더링을 수행할 때 훨씬 안정적인 스테레오 동작을 보장합니다.
  - **[역주]** 원문의 `"pre 2007"`은 하이픈을 붙여 `"pre-2007"`로 표기하는 것이 일반적입니다.
- 또한 애너글리프(anaglyph) 스테레오의 게인(gain) 및 기타 설정처럼 스테레오 제시의 여러 요소를 매개변수화해 제어할 수 있습니다.

## 원문 미확인 사항

- `bufferid`를 생략하고 현재 상태만 조회할 때 및 모노 모드에서 호출했을 때 `currentbuffer`의 구체적 반환값: `미확인`
- `stereoModes` `1`·`11` 이외의 스테레오 모드에서 `param1`의 용도 및 `param1` 생략 시 기본값: `미확인`
- 짝수(`0`)·홀수(`1`) 비디오 주사 주기 중 어느 쪽이 좌안·우안에 고정 매핑되는지 여부: `미확인`

## 관련 함수

- `OpenWindow`, `Flip`
