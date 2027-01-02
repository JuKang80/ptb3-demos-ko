# SimpleHDRDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SimpleHDRDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SimpleHDRDemo — HDR 이미지 표시 기본 데모](../../docs/PsychDemos/SimpleHDRDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
SimpleHDRDemo([imfilename])
```

호환되는 HDR 디스플레이 구성에서 고동적범위(high dynamic range, HDR) 이미지를 불러와 표시합니다.

아무 키나 누르면 데모가 종료됩니다.

- `imfilename`: 불러올 HDR 이미지의 선택적 파일 이름입니다. 생략하면 MATLAB에 기본 포함된 표준 HDR 데모 이미지를 불러오며, 기본 데모 이미지가 없으면 중단됩니다. 현재는 `'.hdr'` RGBE 이미지만 지원합니다.

HDR 디스플레이의 시스템 요구 사항과 설정 안내는 `help PsychHDR`를 참고하십시오. 요구 사항이 충족되었다면 이 간단한 데모에서 보여 주는 것처럼 표준 Psychtoolbox 시각 자극 스크립트를 HDR 스크립트로 변환하는 것은 매우 직관적입니다. 스크립트를 다음과 같이 수정하십시오.

1. 다음과 같은 기존 호출 대신:
   ```matlab
   win = Screen('OpenWindow', screenid);
   ```
   HDR 지원 그래픽 카드에 연결된 HDR 지원 디스플레이 장치에 전체 화면(fullscreen) 화면 창을 열기 위해(가장 최소한의 설정으로) 다음 순서를 사용합니다:
   ```matlab
   PsychImaging('PrepareConfiguration');
   PsychImaging('AddTask', 'General', 'EnableHDR');
   win = PsychImaging('OpenWindow', screenid);
   ```
2. HDR 이미지 파일을 `double()` 정밀도 행렬로 불러오기 위해 `imread(imfilename)` 대신 `HDRRead(imfilename)`을 사용합니다.
3. 선택 사항: 이미지 행렬에서 특정 정밀도의 부동소수점 정밀도 HDR 텍스처를 강제로 생성하려면 `Screen('MakeTexture', ...)`의 선택적 `'floatprecision'` 플래그를 `1` 또는 `2`로 설정합니다. 기본적으로 `'floatprecision'`은 HDR 이미지 처리 및 표시의 최대 정밀도인 단정밀도 부동소수점 `fp32` 형식에 해당하는 `2`로 선택됩니다.

HDR 디스플레이 모드를 사용자화하기 위해 `PsychImaging('AddTask', 'General', 'EnableHDR');`에 전달할 수 있는 추가 선택적 매개변수는 `help PsychImaging`의 `'EnableHDR'` 절을 참고하십시오. `PsychImaging('AddTask', 'General', 'EnableHDR')`로 전체 화면 HDR 디스플레이 창을 열고 초기 설정을 마친 뒤 실행 중에 HDR 디스플레이를 추가로 제어하는 보조 하위 함수들은 `help PsychHDR`를 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/SimpleHDRDemo.m`
