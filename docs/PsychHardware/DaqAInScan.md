# DaqAInScan — 아날로그 입력 스캔

- 원문: https://psychtoolbox.org/docs/DaqAInScan
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (옵션 비트 내부 정의와 변경 이력은 제외)

`[data, params] = DaqAInScan(DeviceIndex, options)` 형태로 써요. 클록 기반 아날로그-디지털 변환으로 여러 아날로그 입력 채널을 지정한 속도로 샘플링해 호스트로 보내요. 한 번의 호출로 끝내며 샘플링이 끝날 때까지 컴퓨터를 붙잡아요. 샘플링 중에도 컴퓨터를 쓰려면 DaqAInScanBegin·DaqAInScanContinue·DaqAInScanEnd를 나눠 써요.

USB-1608FS는 USB-1208FS와 크게 달라요. "channel"의 의미가 다르고, `options.FirstChannel`·`options.LastChannel` 사용 권고가 1208FS와 반대예요. 1208FS는 게인 큐로 특정 채널을 고를 수 있지만 1608FS는 그 동작을 허용하지 않아요.

[역주] 원문 상단 경고에 "oppostite"(opposite의 오타)와 "FIrstchannel" 표기가 있어요.

채널 지정은 두 가지예요. `FirstChannel`·`LastChannel` 쌍으로 지정하거나, 임의의 `channel` 목록으로 지정해요. 원문은 후자를 권해요. `channel`과 함께 원하는 게인 `range` 목록도 줘요. First/Last 방식을 쓰면 채널에 마지막으로 설정된 게인(AIn이나 ALoadQueue로 설정)을 쓰지만, DaqAInScan은 그 게인을 모르므로 전압 환산 스케일 팩터를 계산할 때 게인 범위 3을 임의로 가정해요. 그래서 channel과 range를 함께 주는 편이 좋아요.

`data`는 채널당 한 열인 N×M 행렬이에요. 각 읽기는 리포트의 16비트 값에 기반한 double이고, USB-1208FS에서는 상위 12비트만 유효해요. `params.fActual`은 실제 샘플링 주파수(채널당 초당 샘플)이고 요청한 `options.f`에 가장 가깝게 맞춰져요. `params.times`는 PsychHID가 data의 리포트를 받은 시각(GetSecs)이에요.

`DeviceIndex`는 `PsychHID('Devices')`가 반환한 배열에서 원하는 USB-1208FS 장치의 인터페이스 0에 해당하는 작은 정수예요.

`options.channel`은 길이 1~8의 벡터로, 값 0~15가 여덟 개 디지타이저를 이용한 단일 종단(single-ended) 또는 차동(differential) 측정을 골라요. 기본적으로 DaqAInScan이 AInScan 명령 전에 DaqALoadQueue를 호출해 장치로 보내 줘요. 채널 값은 0~3이 0-1, 2-3, 4-5, 6-7 차동, 4~7이 1-0, 3-2, 5-4, 7-6 차동, 8~15가 0~7 단일 종단이에요.

`options.range`는 channel과 같은 길이의 벡터로 값 0~7이 대응 채널의 게인(전압 범위)을 정해요. 지정하지 않으면 단일 종단 측정이 아닌 한 전압 환산에 값 3을 가정해요. 단일 종단 측정은 범위가 항상 ±10 V라서, 채널이 7보다 크면 그 채널의 range 값은 무시돼요. 1208FS 매핑은 0=1배(±20 V), 1=2배(±10 V), 2=4배(±5 V), 3=5배(±4 V), 4=8배(±2.5 V), 5=10배(±2 V), 6=16배(±1.25 V), 7=20배(±1 V)예요.

`options.FirstChannel`(0~15)과 `options.LastChannel`(0~15)은 스캔의 처음·마지막 채널이에요. 원문은 이 방식을 권하지 않고 options.channel을 권해요. First/Last를 지정하면 channel과 range는 지정하지 않아요. FirstChannel이 LastChannel보다 크면 스캔이 감겨요(예: 14와 1이면 14, 15, 0, 1). 옛 이름 lowChannel·highChannel은 폐기됐어요.

`options.count`는 채널당 원하는 샘플 수로, 32비트 범위 1~4e9 또는 INF예요. INF는 USB-1208FS의 연속 데이터 수집 모드를 켜서 무기한 돌아요.

`options.ReleaseTime`은 `options.continue`가 1이고 `options.count`가 Inf일 때만 유효해요. 가까운 미래의 적당한 시각으로 설정하고 DaqAInScanContinue를 부르면 장치 FIFO에서 데이터를 꺼낼 수 있어요. 자주 부르면 데이터를 잃지 않지만, 그렇지 않으면 FIFO가 차서 데이터를 잃어요.

`options.f`는 원하는 샘플링 주파수(채널당 초당 샘플)로, 스캔 채널 수 c에 대해 0.596/c ~ 10e6/c Hz 범위예요.

`options.immediate`는 1=즉시 전송 모드, 0(기본값)=블록 전송 모드예요. 낮은 샘플링 속도에서는 즉시 전송이 수신 지연을 줄여요. 샘플마다 2바이트 리포트로 바로 보내고, 버퍼(62바이트)가 찰 때까지 기다리지 않아요. 데이터 손실을 피하려면 전체 샘플링 속도가 초당 2,000샘플을 넘을 때 쓰지 않아요. `options.print`를 켜면 즉시 모드의 1샘플 리포트(2바이트)와 블록 모드의 31샘플 리포트(62바이트) 차이가 보여요.

`options.trigger`는 1=외부 트리거 사용, 0(기본값)이에요. 외부 트리거로 데이터 수집을 동기 시작할 수 있어요. 비트가 켜지면 장치는 적절한 트리거 에지를 감지할 때까지 기다렸다가 지정 속도로 샘플링을 시작하고, 트리거 전에는 메시지를 보내지 않아요.

`options.retrigger`는 1=재트리거 모드, 0(기본값)=일반 트리거예요. 트리거를 쓸 때만 사용하고, 연속 모드에서 options.count개 샘플을 얻은 뒤 트리거를 다시 무장해요.

`options.sendChannelRange`는 1(기본값)이면 options.channel·options.range 목록을 AInScan 명령 전에 DaqALoadQueue로 장치에 보내고, 0이면 보내지 않아요. 목록이 장치에 남아 있어 한 번 보낸 뒤에는 건너뛰어 시간을 아낄 수 있어요. 0으로 둬도 channel과 range 인자는 여전히 줘야 해요. 채널 수를 알아야 AInScan 명령의 count·주파수 파라미터를 설정할 수 있기 때문이에요. FirstChannel·LastChannel을 주면 기본값은 0이에요.

[역주] 원문은 이 옵션 설명에서 "before the sending the"로 관사가 겹치고, "DaqAinScan"으로 대소문자가 어긋난 표기가 있어요.

`options.queue`는 1=채널 게인 큐(channel·range) 사용, 0=FirstChannel·LastChannel 사용이에요. 직접 설정할 필요 없이 준 파라미터에 따라 자동으로 정해져요.

`options.print`는 1=리포트 진단 출력 켜기, 0(기본값)=진단 없음이에요. `options.begin`은 1(기본값)이면 새 스캔을 시작하고, `options.continue`는 1(기본값)이면 PsychHID 안에서 리포트를 받고, `options.end`는 1(기본값)이면 끝날 때까지 기다려 결과를 반환해요. `options.nodiscard`는 선택 필드로, 1이면 연속 번호 리포트 검사를 건너뛰어 데이터를 버리지 않아요.

제한: Measurement Computing 문헌은 50 kHz를 언급하지만 이론적 한계예요. 2005년 4월 17일 기준 DaqAInScan은 채널 수 c에 대해 2000/c 채널당 초당 샘플을 달성해요.

USB-1608FS 차이: 1608FS는 연속 채널만 샘플링할 수 있어 임의 순서 샘플링이 안 돼요. 그래서 FirstChannel을 LastChannel보다 높게 설정할 수 없어요. 아래에 없는 옵션은 1208FS와 같게 동작해요.

- `options.channel`은 무시돼요(경고는 나옴). 1608FS에서는 이 방식을 쓰지 않아요.
- `options.range`는 스칼라거나 `FirstChannel:LastChannel` 벡터와 같은 길이의 벡터예요. 값은 0~7이고 매핑은 0=1배(±10 V), 1=2배(±5 V), 2=4배(±2.5 V), 3=5배(±2 V), 4=8배(±1.25 V), 5=10배(±1 V), 6=16배(±0.625 V), 7=32배(±0.3125 V)예요. range를 주면 DaqALoadQueue를 대신 호출하고, 안 주면 게인을 바꾸지 않는 것으로 보고 호출하지 않아요. 게인을 읽을 수 없어 DaqALoadQueue 호출 시 환경설정 파일이 만들어지거나 편집돼요.
- `options.FirstChannel`(0~7)을 안 주면 0으로 가정해요. `options.LastChannel`(FirstChannel~7)을 안 주면 FirstChannel만 샘플링해요.
- `options.retrigger`는 1608FS 옵션이 아닌 것으로 보여요. "external sync"가 같은 것일 수 있지만 구현되지 않았어요.
- `options.queue`도 옵션이 아니에요.
- 1208FS에는 없는 옵션으로 `options.burst`, `options.ExternSync`, `options.debug`가 있고 모두 기본값 0이에요. burst는 버스트 모드 수집인데 immediate와의 차이가 명확하지 않고 테스트되지 않았어요. ExternSync는 외부 동기 신호 사용으로, 두 Daq를 동시에 수집할 때 동기 단자를 연결하고 한쪽이 동기 신호를 내보내게 설정한 뒤 이 옵션을 1로 두는 용도로 보여요. debug는 원문 작성자도 용도를 모른다고 해요.

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqAInScanBegin, DaqAInScanContinue, DaqAInScanEnd, DaqDeviceIndex, DaqDIn, DaqDOut, DaqAIn, DaqAOut, DaqAInScan, DaqAOutScan.
