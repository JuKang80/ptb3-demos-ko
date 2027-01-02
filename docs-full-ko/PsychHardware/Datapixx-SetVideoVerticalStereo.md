# Datapixx('SetVideoVerticalStereo') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoVerticalStereo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoVerticalStereo') — 주사율 2배 좌·우 눈 수직 스테레오 설정](../../docs/PsychHardware/Datapixx-SetVideoVerticalStereo.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoVerticalStereo', mode(0=NO_STEREO,1=STEREO,2=AUTO));
```

연속된 프레임에 왼쪽/오른쪽 눈 이미지를 생성하도록 주사율(refresh rate)을 두 배로 높이는 동작을 설정합니다.

Datapixx에는 스테레오 고글(stereo goggles)을 구동하기 위한 산업 표준 VESA mini-DIN-3 커넥터가 있습니다. 고글을 구동하는 가장 쉬운 방법은 상단에 왼쪽 눈 이미지, 하단에 오른쪽 눈 이미지가 들어 있는 단일 비디오 프레임을 Datapixx가 수신하도록 하는 것입니다. 그러면 Datapixx가 왼쪽 이미지와 오른쪽 이미지 사이에 수직 동기(vertical sync)를 삽입하여, 두 눈의 이미지가 원래 주사율의 두 배 속도로 디스플레이에 순차적으로 표시되도록 합니다. 이 모드에서는 Datapixx가 입체 이미지와 완벽하게 정렬되도록 VESA 스테레오 포트를 자동으로 구동합니다.

`SetVideoVerticalStereo`의 `mode`는 다음 값 중 하나를 가질 수 있습니다.

- `0`: `NO_STEREO`, 일반 동작입니다.
- `1`: `STEREO`, Datapixx가 주사율을 두 배로 높여 L/R 이미지를 표시하고 고글을 구동합니다.
- `2`: `AUTO` (기본값), 비디오의 수직 해상도가 수평 해상도를 초과할 때 Datapixx가 자동으로 `STEREO`로 전환합니다.

수직 스테레오 모드를 사용할 때는 일정한 픽셀 간격을 유지하기 위해 세로로 긴 프레임 버퍼를 지정하는 것이 유용할 수 있습니다. 잘 작동하는 한 가지 예시는 60 Hz에서 800×1243 픽셀의 프레임 버퍼를 지정하는 것입니다. Datapixx는 이미지의 가운데 43개 라인에 수직 동기/블랭크(vertical sync/blank)를 삽입하여, 왼쪽 눈과 오른쪽 눈 각각에 대해 120 Hz의 800×600 이미지를 생성합니다. 800×1243과 같은 비표준 DVI 해상도를 생성하는 데 사용하는 유틸리티는 호스트 운영체제에 따라 다릅니다. 예를 들면 다음과 같습니다.

- OS X 사용자는 `http://www.madrau.com/indexSRX4.html`에서 SwitchResX를 다운로드할 수 있습니다.
- Windows에서는 `http://www.entechtaiwan.com/util/ps.shtm`의 PowerStrip을 사용할 수 있습니다.
- Linux 사용자는 대개 자신만의 비디오 드라이버 "모드 라인(mode lines)"을 직접 작성할 수 있습니다.

### 관련 항목 (See also)

`SetVideoMode`, `GetVideoStatus`
