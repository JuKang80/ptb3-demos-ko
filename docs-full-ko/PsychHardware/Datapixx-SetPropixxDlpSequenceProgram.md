# Datapixx('SetPropixxDlpSequenceProgram') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixxDlpSequenceProgram
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetPropixxDlpSequenceProgram') — PROPixx DLP 시퀀서 설정](../../docs/PsychHardware/Datapixx-SetPropixxDlpSequenceProgram.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetPropixxDlpSequenceProgram' [, program=0]);
```

PROPixx DLP 시퀀서(sequencer)를 설정합니다.

PROPixx는 LED 광원 엔진을 사용하여 DLP 이미징 칩을 조명합니다. 지정된 `program`은 비디오 비트 평면(bit planes)이 LED와 DLP 마이크로미러(micromirrors)를 구동하는 방식을 결정합니다. `program`은 다음 값 중 하나를 가질 수 있습니다.

- `0`: `RGB` — 일반 비디오 처리(Normal video processing).
- `1`: `RB3D` — 적색/청색 채널에 좌/우안 입체 그레이스케일 영상이 포함됩니다. 이 모드는 120 Hz 이하의 주사율만 지원합니다.
- `2`: `QUAD4X` — 4개의 디스플레이 사분면(quadrants)을 4배 주사율(최대 480Hz)로 투사합니다. 프레임 순서는 `TopLeft`, `TopRight`, `BottomLeft`, `BottomRight`입니다.
- `5`: `QUAD12X` — 4개의 디스플레이 사분면 × 3개의 RGB 채널을 그레이스케일로 12배 주사율(최대 1440Hz)로 투사합니다. 프레임 순서는 `RedTopLeft`, `RedTopRight`, `RedBottomLeft`, `RedBottomRight`, `GreenTopLeft`...`BlueBottomRight`입니다.
- `6`: `RGB` — 교정된 고비트 심도(Calibrated high bit depth).
- `9`: `GREY3X` — 각 색상 정보를 360Hz에서 하나의 픽셀로 사용하고 그 사이에 빈 프레임(blank frame)을 추가하여 720Hz를 생성함으로써 640x1080@360Hz RGB 비디오를 1920x1080@720Hz 그레이스케일 비디오로 변환합니다.
- `10`: `GREY720` — 1280x720@240Hz RGB를 사용하여 적색, 녹색, 청색 프레임을 720Hz 그레이스케일로 순차 표시합니다.
