# IsomerizationsInEyeDemo — 사람 눈의 광수용체 이성질화 계산 데모

- 원문: https://psychtoolbox.org/docs/IsomerizationsInEyeDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

툴박스 루틴을 써서 광수용체 이성질화(isomerization)를 계산하는 방법을 보여 줘요. 소속 폴더는 PsychDemos예요. 호출 구문과 인자는 원문에 없어 미확인이에요.

이 계산은 사람 눈을 대상으로 해요. PR-650으로 watts/sr-m^2-wlinterval 단위로 측정한 스펙트럼에서 시작하거나, 상대 스펙트럼과 명소시 트롤랜드(photopic troland) 값에서 시작해요.

원문에는 이 데모 루틴과 관련 자료 루틴이 CIE 생리 원추 기본값(cone fundamentals)을 구현한 더 최근 코드와 더 잘 통합돼야 하고, 전체가 더 잘 문서화돼야 한다는 메모가 있어요. 특히 CIE 원추 기본값을 온전한 파라미터 형태로 주고, 결과 좌표가 실제 단위의 이성질화율이 되도록 실제 에너지·양자 감도를 주는 추가 파라미터까지 갖춘 광수용체 구조체 기본값이 있어야 한다는 내용이에요. 같이 보기로 IsomerizationsInDishDemo, CIEConeFundamentalsTest, ComputeCIEConeFundamentals, ComputeRawConeFundamentals, DefaultPhotoreceptors, FillInPhotoreceptors, PrintPhotoreceptors, RetIrradianceToIsoRecSec가 적혀 있어요.

파일 위치는 `Psychtoolbox/PsychDemos/IsomerizationsInEyeDemo.m`이에요.

[역주] 원문의 sensitivites는 sensitivities의 오타로 보여요. 또 같이 보기 앞부분의 "(DefaultPhotoreceptors](PrintPhotoreceptors))" 링크 표기가 깨져 있고, 변경 이력의 AborbtanceToAbsorbance도 오타로 보여요.
