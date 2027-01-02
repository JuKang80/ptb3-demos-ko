# DeinterlacerTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DeinterlacerTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DeinterlacerTest — 내장 GLSL 실시간 디인터레이스 셰이더 테스트](../../docs/PsychTests/DeinterlacerTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
DeinterlacerTest([sf][,imgname][,method])
```

PTB `Texture`로 주어지고 `Screen('MakeTexture')`를 통해 그려지는 비디오 이미지를 즉석에서 디인터레이싱(on-the-fly deinterlacing)하기 위한 OpenGL GLSL 프래그먼트 셰이더(Fragmentshader)인 Psychtoolbox 내장 GLSL 실시간 디인터레이스 셰이더를 테스트(겸 시연)합니다.

매개변수: `'imgname'`은 선택 사항입니다. 지정하면 해당 이름의 이미지 파일을 테스트 입력으로 불러오고, 그렇지 않으면 MATLAB에서 합성 테스트 패턴을 생성합니다.

`sf` — 이미지 크기를 조정하는 선택적 스케일 인자(scalefactor).

### `method` — 디인터레이스 방식 선택:

`0` = 없음. `1` = 주사선 대체(Replacement of lines), `2` = 주사선 평균(Averaging of lines).

각 연산의 정확한 정의는 `Psychtoolbox/PsychOpenGL/PsychGLSLShaders` 아래의 셰이더 소스를 참고하십시오.

### 보여야 하는 결과 (입력 이미지 파일을 제공하지 않았다고 가정할 때):

먼저 빨간색과 녹색 색상 그라데이션이 번갈아 나타나는 이미지가 보입니다. 이것은 짝수 행에는 빨간색만, 홀수 행에는 녹색 그라데이션만 들어 있는 인터레이스(interlaced) 테스트 패턴입니다.

아무 키나 누르십시오.

그런 다음 키를 눌렀다 떼면 이미지가 전체가 빨간색인 이미지(두께가 두 배인 빨간색 그라데이션만 표시)와 전체가 녹색인 이미지 사이를 번갈아 전환해야 합니다. 이것은 인터레이스 이미지의 짝수, 홀수, 짝수, 홀수 ... 하프 필드(half-fields)가 번갈아 디인터레이싱된 결과입니다.

`ESCape` 키를 두 번 누르면 데모가 종료됩니다.

다른 화면이 보이거나, 검은 화면만 나오거나, 오류와 함께 중단된다면 사용 중인 하드웨어가 디인터레이스 셰이더를 실행할 수 없는 것일 가능성이 크며 어쩔 수 없습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/DeinterlacerTest.m`
