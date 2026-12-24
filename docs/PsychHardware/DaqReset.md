# DaqReset — Daq 장치 리셋과 통신 재수립

- 원문: https://psychtoolbox.org/docs/DaqReset
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (경험담 부분은 요약)

`err=DaqReset(DeviceIndex)`

USB-1208FS 자체나 통신에 문제가 있다고 보고, 통신을 다시 세우려고 장치를 다시 열거(re-enumerate)한 뒤 리셋 명령을 보내 장치가 스스로 리셋하게 하고, 다시 열거해 통신을 재수립해요.

1208FS에서는 `clear PsychHID`가 일으키는 문제를 피하려고, DaqReset을 부르는 대신 USB 케이블을 뽑았다 다시 꽂고 MATLAB을 종료했다 다시 시작하라는 권고가 있어요(Denis의 경험으로는 이 조합이 항상 정상 통신을 복원했다고 해요).

1608FS에서는 반대 권고가 붙어 있어요. 이 함수는 `clear PsychHID`를 두 번 부르지만 그래도 한 번 더 실행해야 통신이 제대로 서는 경우가 잦았고, DaqReset 뒤에 `clear PsychHID`를 추가로 실행하면 MATLAB 재시작이나 케이블 재연결 없이 해결됐다는 경험담이에요(mpr). 그 뒤 `daq=DaqFind`나, Measurement Computing A/D 변환기가 둘 이상이면 `daqs=DaqDeviceIndex`를 시도하라고 해요. Snow Leopard·Matlab R2010a에서 응답 없는 1208FS도 같은 호출로 복구됐다는 기록도 있어요(sdv).

같이 보기: Daq, DaqFunctions, DaqPins, DaqTest, PsychHIDTest, DaqFind, DaqDeviceIndex.
