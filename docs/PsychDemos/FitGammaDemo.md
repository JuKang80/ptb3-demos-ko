# FitGammaDemo — 측정 감마 자료에 함수 맞추기 데모

- 원문: https://psychtoolbox.org/docs/FitGammaDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

FitGamma 함수를 써서 측정된 감마 자료에 여러 함수를 맞추는(fitting) 방법을 보여 주는 데모예요. 소속 폴더는 PsychDemos예요. 호출 구문과 인자는 원문에 없어 미확인이에요.

보통 보정(calibration)을 수행하는 스크립트에서 전체 감마 표를 만들려고 FitGamma를 불러요. FitGamma는 MATLAB Optimization Toolbox를 써요.

원문은 FitGamma가 이제 조금 구식이 됐다고 적어요. 보통은 CalibrateFitGamma 함수를 거쳐 부르기 때문이에요. 그 함수는 맞추기 선택지가 더 많지만 보정 구조체(calibration structure)에 더 묶여 있어요. 같이 보기로 RefitCalGamma, CalibrateFitGamma, FitGamma가 적혀 있어요.

파일 위치는 `Psychtoolbox/PsychDemos/FitGammaDemo.m`이에요.
