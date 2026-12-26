# HDRTest — 색도계로 HDR 디스플레이 테스트

- 원문: https://psychtoolbox.org/docs/HDRTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
HDRTest([dotest=all][, meterType=7][, highprecision=0][, screenid=max][, filename='hdrmeasurements.mat'])
```

색도계를 이용해 HDR 디스플레이 동작의 기본 정확성 테스트와 평가를 수행해요. 적합한 HDR 지원 디스플레이 설정과 모니터에서 HDR-10 디스플레이 모드가 충분히 정확하고 정밀한 결과를 내는지 테스트해요.

휘도와 색도, 즉 XYZ 삼자극값을 측정할 지원 광도계나 색도계가 연결돼 있어야 해요. 지원 장치는 'help MeasXYZ'에 적힌 것들이에요.

- `dotest` — 어떤 테스트를 할지 고르는 벡터예요. 기본값은 모든 테스트예요. `dotest = [luminance, redprimary, greenprimary, blueprimary]` 형태라서 [1 0 0 0]이면 휘도 테스트만, [0 1 0 0]이면 빨강 원색 테스트만, [1 1 1 1]이면 전부 해요.
- `meterType` — 쓸 측정 장치의 id 코드로, 'help MeasXYZ'에 적혀 있어요. 기본값은 CRS ColorCal2인 7이에요. 0을 지정하면 아무것도 측정하지 않고 가능한 한 빨리 실행하는 예행 연습(dry run)이 돼요. -1이면 수동 측정과 데이터 입력을 요청해요. 테스트 자극을 표시하고 삐 소리를 낸 뒤, 외부 수동 색도계로 측정하고 키를 누르기를 기다려요. 키를 누르면 측정한 휘도를 니트(nits) 단위로 키보드에 입력하고 ENTER를 눌러 입력을 마치라는 안내가 나와요. 그다음 측정으로 넘어가요. 니트 값 대신 q를 입력하면 현재 측정 실행을 중단할 수 있고, 잘못된 입력은 '숫자가 아님'을 뜻하는 NaN으로 저장돼요. CMCheckInit()이 지원하지 않지만 Matlab/Octave 코드로 제어할 수 있는 색도계가 있으면, meterType 3을 지정하고 Matlab/Octave 함수 검색 경로에 CRSColorInit()(초기화), CRSColorClose()(종료), XYZ = CRSColorMeasXYZ()(XYZ 삼자극값 측정) 함수를 제공해 직접 측정을 자동화할 수 있어요. 이는 CRS 색상 툴박스의 내장 지원을 자기 색도계용으로 빌려 쓰는 방식이에요.
- `highprecision` — 1로 설정하면 기본값 0이 요청하는 10 bpc 선형 프레임버퍼 대신 fp16 16 bpc 비선형 부동소수점 프레임버퍼를 요청해요. 인코딩된 신호의 정밀도를 10비트에서 최대 12비트까지 올릴 수 있어요. MS-Windows에서 쓰면 셰이더가 계산한 PQ 값 불일치에 대한 잘못된 경고가 인쇄되는데, Windows에서는 fp16 모드에 PQ를 쓰지 않으므로 지금은 정상이라고 적혀 있어요. 2로 설정하면 16 bpc 고정소수점 프레임버퍼를 요청해 최대 16 bpc 선형 정밀도가 가능하지만, 실제로는 2021년 초 하드웨어에서 최대 12 bpc예요. 대부분의 운영체제·드라이버·GPU 조합에서는 이 16 bpc 모드가 실패해요.
- `screenid` — 쓸 화면이에요. 기본값은 최대 화면 id예요.
- `filename` — 결과를 저장할 파일 이름이에요. 기본값은 현재 작업 디렉터리의 'hdrmeasurements.mat'예요.

ESCAPE 키를 누르면 언제든 테스트를 중단할 수 있어요.
