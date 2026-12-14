% IsomerizationsInDishDemo
%
% 툴박스 루틴을 이용해 광수용체 isomerization(이성화 반응)을 계산하는
% 방법을 보여줍니다. 이 계산은 접시에 놓인 망막(retina in a dish) 표본을
% 대상으로 하므로 망막 앞쪽(pre-retinal) 흡수는 전혀 포함하지 않습니다.
% 파라미터는 기니피그(Guinea Pig) 망막에 맞춰져 있습니다.
% spd_apparatusrel.mat 파일에는 계산의 기준이 되는 빛의
% 상대 스펙트럼이 들어 있습니다.
%
%
% 주의(DHB, 7/19/13): 이 데모 루틴과 관련 데이터 루틴
% (DefaultPhotoreceptors, FillInPhotoreceptors, PrintPhotoreceptors)은
% CIE 생리학적 원추 세포 기본 함수(physiological cone fundamentals)를 구현한
% 최신 코드와 더 잘 통합되어야 하며, 관련 자료 전체에 문서화도
% 보강되어야 합니다. 다음 함수도 참고하십시오.
%    IsomerizationsInDishDemo
%    CIEConeFundamentalsTest
%    ComputeCIEConeFundamentals
%    ComputeRawConeFundamentals
%    DefaultPhotoreceptors
%    FillInPhotoreceptors
%    PrintPhotoreceptors
%    RetIrradianceToIsoRecSec
% 특히, 광수용체 구조체(photoreceptors structure)에 CIE 원추 세포 기본 함수를
% 파라미터까지 모두 갖춘 기본값을 마련하고, 실제 에너지/양자 감도를
% 산출하는 추가 파라미터를 함께 제공하여 결과 좌표가 실제 단위의
% isomerization rate가 되도록 해야 합니다.
% 거의 다 된 것 같지만, 문서화와 정리가 더 필요합니다.
%
%
%
% 05/06/03 lyin Wrote it.
% 06/26/03 dhb	Rewrote to be self-contained, plus new calling conventions.
% 07/10/03 dhb  Various tuning.
% 07/11/03 dhb  Grab data through subroutines.  Get rid of integration time.
% 04/2/13  dhb  Change clear to clear, and close figs.
% 04/27/13 dhb  Improve comments.
% 7/19/13  dhb  Print out photoreceptors structure using PrintPhotoreceptors.
% 8/11/13  dhb  Protect against case when absorbance is provided directly.
% 05/26/14 dhb  Dusted off.

%% 초기화
clear; close all;

%% 광수용체 특성 설정
%
% photoreceptors 구조체에 핵심 파라미터 값(동공 크기, 안구 길이,
% 망막 앞 흡수 등)이 채워집니다.
%
% DefaultPhotoreceptors 루틴은 상위 수준(high level) 호출입니다.
% 상위 수준 설명자(예: 'GuineaPig')에 따라 'source' 필드와
% 일부 값을 채워 줍니다. 사용 가능한 옵션은 이 루틴의
% 도움말(help)을 참고하십시오.
%
% FillInPhotoreceptors 루틴은 source에 따라 각 필드의
% 실제 값을 가져옵니다.
%
% 감을 잡으려면 첫 번째 호출 후와 두 번째 호출 후에
% photoreceptors 구조체에 무엇이 들어 있는지 확인해 보십시오.
photoreceptors = DefaultPhotoreceptors('GuineaPig');
photoreceptors = FillInPhotoreceptors(photoreceptors);

%% 이 스크립트에서 공통으로 사용할 파장 샘플링 정의
% 
% S는 파장(nm)을 [시작값, 간격, 샘플 수]로 나타낸 [start delta nsamples]입니다.
% 이것이 PTB의 표준 관례입니다.
S = photoreceptors.nomogram.S;

%% 빛 스펙트럼 계산.  이 부분은 Lu Yin이 자신의 장치에서 조도(irradiance)를
% 보정하는 방식에 기반하지만, 뒤따르는 코드는 입사 조도만
% quanta/[sec-um2-wlinterval] 단위로 있으면 됩니다.
%
% 먼저 CVI 스펙트럼 복사계(spectral radiometer)로 빛의 상대 스펙트럼을
% 측정합니다. 그다음 광대역 복사계(broadband radiometer)로 빛의 절대 파워를
% 측정해 총 파워를 와트(W) 단위로 얻습니다. 복사계는 크기를 아는
% 핀홀(pinhole)을 통해 빛을 받습니다. 이 정보로 입사 파워를
% watts/um^2-wlinterval 단위로 구할 수 있습니다.
% WattsToRetIrradiance 루틴이 장비 보정 정보와 상대 스펙트럼을 고려해
% 변환을 수행합니다. 여기서 상대 스펙트럼은 그냥 불러옵니다.
%
load spd_apparatusrel										% 장치에서 측정한 상대 스펙트럼
readingInWatts = 0.0128e-6 ;  								% 와트 단위(0.0128 uWatts)
[irradianceWatts,irradianceS] = WattsToRetIrradiance( ...
	spd_apparatusrel,S_apparatusrel,readingInWatts);
irradianceQuanta = EnergyToQuanta(irradianceS,irradianceWatts);
figure(1); clf; set(gcf,'Position',[100 400 700 300]);
subplot(1,2,1); hold on
set(plot(SToWls(irradianceS),irradianceQuanta,'r'),'LineWidth',2);
set(title('Light Spectrum'),'FontSize',14);
set(xlabel('Wavelength (nm)'),'FontSize',12);
set(ylabel('Quanta/sec-um^2-wlinterval'),'FontSize',12);

%% 실제 계산은 툴박스 함수로 수행합니다. 자세한 내용은 해당 함수의
% 도움말(help)을 참고하십시오.
[isoPerConeSec,absPerConeSec,photoreceptors] = ...
	RetIrradianceToIsoRecSec(irradianceWatts,S,photoreceptors);

%% 양자(quantal) 단위로 표현한 유효 광수용체 감도(흡수 확률)를
% 보여주는 그래프를 만듭니다.
subplot(1,2,2); hold on
set(plot(SToWls(S),photoreceptors.effectiveAbsorptance(1,:),'g'),'LineWidth',2);
set(plot(SToWls(S),photoreceptors.effectiveAbsorptance(2,:),'b'),'LineWidth',2);
set(plot(SToWls(S),photoreceptors.effectiveAbsorptance(3,:),'k'),'LineWidth',2);
set(title('Effective Absorptance'),'FontSize',14);
set(xlabel('Wavelength (nm)'),'FontSize',12);
set(ylabel('Probability'),'FontSize',12);
axis([300 800 0 1]);

%% photoreceptors 구조체 출력
fprintf('\n');
PrintPhotoreceptors(photoreceptors);
fprintf('\n');

%% 계산 결과를 요약한 표 출력
fprintf('***********************************************\n');
fprintf('Isomerization calculations for retina in a dish\n');
fprintf('\n');
fprintf('Photoreceptor Type             |\t       M\t       S\t     Rod\n');
fprintf('______________________________________________________________________________________\n');
fprintf('\n');
if (isfield(photoreceptors,'OSlength') && ~isempty(photoreceptors.OSlength.value))
    fprintf('Outer Segment Length           |\t%8.1f\t%8.1f\t%8.1f\t um\n',photoreceptors.OSlength.value);
end
if (isfield(photoreceptors,'OSdiameter') && ~isempty(photoreceptors.OSdiameter.value))
    fprintf('Outer Segment Diameter         |\t%8.1f\t%8.1f\t%8.1f\t um\n',photoreceptors.OSdiameter.value);
end
fprintf('Inner Segment Diameter         |\t%8.1f\t%8.1f\t%8.1f\t um\n',photoreceptors.ISdiameter.value);
fprintf('\n');
if (isfield(photoreceptors,'specificDensity') && ~isempty(photoreceptors.specificDensity.value))
    fprintf('Axial Specific Density         |\t%8.3f\t%8.3f\t%8.3f\t /um\n',photoreceptors.specificDensity.value);
end
fprintf('Axial Optical Density          |\t%8.3f\t%8.3f\t%8.3f\n',photoreceptors.axialDensity.value);
fprintf('Bleached Axial Optical Density |\t%8.3f\t%8.3f\t%8.3f\n',photoreceptors.axialDensity.bleachedValue);
fprintf('Peak isomerization prob.       |\t%8.3f\t%8.3f\t%8.3f\n',max(photoreceptors.isomerizationAbsorptance,[],2));
fprintf('______________________________________________________________________________________\n');
fprintf('\n');
fprintf('Absorption Rate                |\t%4.2e\t%4.2e\t%4.2e\t quanta/photoreceptor-sec\n',...
	absPerConeSec);
fprintf('Isomerization Efficiency       |\t%8.3f\t%8.3f\t%8.3f\n',...
	photoreceptors.quantalEfficiency.value);
fprintf('Isomerization Rate             |\t%4.2e\t%4.2e\t%4.2e\t iso/photoreceptor-sec\n',...
	 isoPerConeSec);
fprintf('In log10 units                 |\t%8.2f\t%8.2f\t%8.2f\t log10(iso)/photoreceptor-sec\n',...
	 log10(isoPerConeSec));
fprintf('______________________________________________________________________________________\n');

