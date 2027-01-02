# testsampletime — 눈 위치 샘플링 함수 타이밍 테스트

> 📘 원문 번역본: [testsampletime — 원문 충실 번역](../../docs-full-ko/PsychContributed/testsampletime.md)

- 원문: https://psychtoolbox.org/docs/testsampletime
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

눈 위치를 샘플링하는 함수들의 타이밍을 테스트하는 루틴이에요. John Palmer가 작성했고 마지막 개정은 6/6/01로 적혀 있어요.

대부분의 테스트는 프로그램 하단의 "getsample" 함수를 대상으로 하고, 'newfloatsampleavailable'와 'newestfloatsample'을 사용해요. 실행하려면 먼저 초기 보정(calibration)을 한 뒤 'O'를 누르며, 켜졌다 꺼지는 응시 표적(fixation target) 여러 개를 보게 돼요. 출력은 MATLAB 명령 창에 나타나요. 보정을 끄고 타이밍만 측정하는 선택지도 있어요.

1부는 세 가지 시간 기준으로 샘플 사건 사이 시간을 측정해요. 샘플 안의 Eyelink 타임스탬프는 항상 4 ms 간격이고, 수신 시점의 getsecs 시간은 1-6? ms로 변하며, 수신 시 보낸 메시지의 Eyelink 타임스탬프도 1-6? ms로 변해요. 마지막 기준은 EDFVIEW로 샘플 시간을 손으로 읽어야 해요. 결론은 샘플링 주기가 대략 4 ms이지만 getSecs 기준으로는 꽤 변동한다는 거예요. 변동이 시행마다 종종 동일하다는 힌트도 적혀 있어요.

2부는 핵심 함수들의 경과 시간을 측정해요. 특히 기록 시작부터 첫 샘플을 가져오기까지의 시간이 중요한데, 이는 눈 움직임을 기록한 뒤 실시간 피드백을 받기까지 지연의 상한을 정해요. 작성자의 테스트에서 이 상한은 15-17 ms였고, Eyelink는 실제 지연이 약 10 ms라고 제안한다고 적혀 있어요.

3부는 EDF 파일의 타임스탬프를 검사해요. 시작부터 첫 기록까지의 시간이 특히 중요하며, 작성자는 startblock부터 synctime까지 15 ms 지연을 관찰했어요. 첫 샘플의 위치는 SYNCTIME 시점 눈 위치의 2 ms 이내였고, 첫 샘플은 SYNCTIME 메시지 뒤 1 ms 미만에 도착했어요. 이는 DOS 기록과 Mac 샘플 사이, 그리고 메시지 전송에서의 지연이 1-2 ms를 넘지 않음을 시사해요. 눈과 DOS 기록 사이의 지연은 아직 측정해야 한다고 적혀 있어요.

이력으로는 5/29/01에 shorteyelinkdemo와 testcalib를 바탕으로 시작했고, 5/30/01 샘플 시간 간격 측정 추가, 5/31/01 다수 개선, 6/1/01 문서 갱신, 6/4/01 meyelinkinit2의 initwindow 대체 버전 사용, 6/5/01 toolbox version 1.1에 맞게 변경, 6/6/01 v3에서 전역 "el" 제거와 초기화 뒤 initeyelinkdefine 이동이 적혀 있어요.

호출 구문과 인자·반환값은 원문에 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkTests/testsampletime.m`예요.
