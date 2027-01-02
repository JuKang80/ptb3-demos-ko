# HDRTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/HDRTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [HDRTest — 색도계 기반 HDR 디스플레이 정확성 테스트](../../docs/PsychTests/HDRTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
HDRTest([dotest=all][, meterType=7][, highprecision=0][, screenid=max][, filename='hdrmeasurements.mat'])
```

색도계(Colorimeter)를 사용하여 HDR 디스플레이 동작에 대한 기본 정확성 테스트와 평가를 수행합니다.

적합한 HDR 지원 디스플레이 구성 및 모니터에서 HDR-10 디스플레이 모드가 충분히 정확하고 정밀한 결과를 출력하는지 테스트합니다.

이 테스트 스크립트는 휘도와 색도(즉 XYZ 삼자극 색상 값)를 측정하기 위해 지원되는 광도계(Photometer) 또는 색도계(Colorimeter)가 연결되어 있어야 합니다. 지원 장치는 `"help MeasXYZ"`에 나열된 장치들입니다.

- `'dotest'`: 수행할 테스트를 선택하는 벡터입니다. 기본값은 "모든 테스트"입니다: `dotest = [luminance, redprimary, greenprimary, blueprimary]`. 예를 들어 `[1 0 0 0]`은 휘도 테스트만 수행하고, `[0 1 0 0]`은 빨강 원색 테스트만 수행하며, `[1 1 1 1]`은 모든 테스트를 수행합니다.
- `'meterType'`: `"help MeasXYZ"`에 나열된 측정 장치의 ID 코드입니다. 기본값은 CRS ColorCal2를 뜻하는 `meterType` `7`입니다. `meterType` `0`을 지정하면 테스트 스크립트가 아무것도 측정하지 않고 가능한 한 빠르게 통과합니다(일종의 드라이 런, dry run).
  `meterType` `-1`은 수동 측정 및 데이터 입력을 요청합니다. 스크립트는 테스트 자극을 표시하고 비프음을 울린 뒤, 사용자가 외부 수동 색도계로 측정하고 키를 누르기를 기다립니다. 키를 누르면 측정된 휘도를 nit 단위로 키보드에서 입력하고 `ENTER`를 눌러 입력을 완료하라는 텍스트가 표시됩니다. 그러면 다음 측정으로 넘어갑니다. 현재 측정 실행은 nit 값 대신 `q`를 입력해 중단할 수 있습니다. 잘못된 입력은 "Not a number"를 뜻하는 `NaN`으로 저장됩니다.
  `CMCheckInit()`가 지원하는 색도계는 없지만 MATLAB/Octave 코드로 제어할 수 있는 색도계를 보유하고 있다면 저희에게 알려 주십시오. `meterType`을 `3`으로 지정한 뒤 MATLAB/Octave 함수 검색 경로에 다음 함수들을 제공하여 직접 측정을 자동화할 수도 있습니다: 색도계를 초기화하는 `CRSColorInit()`, 종료하는 `CRSColorClose()`, 그리고 XYZ 삼자극 값을 측정하는 `XYZ = CRSColorMeasXYZ()`. 이 방법은 내장된 CRS 컬러 툴박스 지원을 "가로채(hijacks)" 자신의 색도계를 편리하게 사용할 수 있게 합니다.
- `'highprecision'`: `1`로 설정하면 10 bpc 선형 프레임버퍼를 요청하는 기본 설정 `0` 대신 출력을 위해 `fp16` 16 bpc 비선형 부동소수점 프레임버퍼를 요청합니다. 이를 통해 인코딩된 신호의 정밀도를 10비트에서 최대 12비트까지 높일 수 있습니다. 단, MS-Windows에서 사용하면 셰이더가 계산한 PQ 값 사이의 불일치에 관한 거짓 경고가 출력된다는 점에 유의하십시오. Windows에서는 `fp16` 모드에 PQ가 사용되지 않으므로 현재로서는 정상입니다.
  `2`로 설정하면 16 bpc 고정소수점 프레임버퍼를 요청하며, 이론상 최대 16 bpc 선형 정밀도를 허용하지만 2021년 초 하드웨어에서는 실제로 최대 12 bpc입니다. 대부분의 운영체제 + 드라이버 + GPU 조합에서 이 16 bpc 모드는 실패합니다.
- `'screenid'`: 사용할 화면 번호입니다. 기본값은 최대 `screenid`입니다.
- `'filename'`: 결과를 저장할 파일 이름입니다. 기본값은 현재 작업 디렉터리의 `'hdrmeasurements.mat'` 파일입니다.

언제든 `ESCAPE` 키를 누르면 테스트를 중단합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/HDRTest.m`
