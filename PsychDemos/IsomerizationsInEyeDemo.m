% IsomerizationsInEyeDemo
%
% 툴박스 루틴들을 사용해 광수용체(photoreceptor) 이성질체화(isomerization)를
% 계산하는 방법을 보여 줍니다. 이 계산은 사람의 눈을 대상으로 하며,
% PR-650으로 측정한 watts/sr-m^2-wlinterval 단위의 스펙트럼에서 시작하거나,
% 상대 스펙트럼과 photopic troland 값에서 시작할 수 있습니다.
%
% 참고: DHB, 7/19/13. 이 데모 루틴과 관련 데이터 루틴들
% (DefaultPhotoreceptors, FillInPhotoreceptors, PrintPhotoreceptors)은
% CIE 생리학적 원뿔 기본함수(cone fundamentals)를 구현한 더 최신 코드와
% 더 잘 통합되어야 하며, 전체 내용도 더 잘 문서화되어야 합니다. 다음도 참고하세요:
%    IsomerizationsInDishDemo
%    CIEConeFundamentalsTest
%    ComputeCIEConeFundamentals
%    ComputeRawConeFundamentals
%    DefaultPhotoreceptors
%    FillInPhotoreceptors
%    PrintPhotoreceptors
%    RetIrradianceToIsoRecSec
% 특히, 광수용체 구조체에 CIE 원뿔 기본함수를 매개변수 그대로 제공하는
% 기본값이 있어야 하고, 여기에 실제 에너지/양자 민감도(energy/quantal
% sensitivities)를 주는 추가 매개변수까지 더해져 결과 좌표가 실제 단위의
% 이성질체화 속도(isomerization rate)가 되어야 합니다. 거의 다 온 것 같지만
% 문서화와 정리가 더 필요합니다.
%
% 07/08/03 dhb  Wrote starting from IsomerizationsInDishDemo.
% 07/11/03 dhb  Grab data through subroutines.  Get rid of integration time.
% 07/15/03 dhb  Take eye size from function.
% 08/14/11 dhb  Comment out saving of T_dogrec at end.  Want to be careful when and where
%               this is done, but the template may be useful someday.
% 03/20/12 dhb  Update cal file for PTB 3.
% 04/09/12 dhb  Add test of irradiance to troland conversion.
% 04/27/13 dhb  More extensive comments.
% 7/19/13  dhb  Print out photoreceptors structure using PrintPhotoreceptors.
%          dhb  Add monochromatic light option to the section that starts with trolands.
% 8/11/13  dhb  Add test of AborbtanceToAbsorbance.
%          dhb  Protect against case when absorbance is provided directly.
% 05/26/14 dhb  Dusted off.
% 6/10/14  npc, dhb  Modifications for accessing calibration data using a @CalStruct object.
% 7/7/14   dhb  Make calStruct object code conditional on the support routines existing on the path.

%% 초기화
clear; close all;

%% 광수용체(photoreceptor) 속성을 설정합니다.
%
% photoreceptors 구조체는 주요 매개변수 값(동공 크기, 안구 길이,
% 망막 전 흡수도(pre-retinal absorbance) 등)으로 채워집니다.
%
% DefaultPhotoreceptors 루틴은 상위 수준(high level)의 호출입니다.
% 상위 수준 설명자(예: 'CIE2Deg')에 따라 'source' 필드와 일부 값을
% 채워 줍니다. 사용 가능한 옵션은 해당 루틴의 help를 참고하세요.
%
% FillInPhotoreceptors 루틴은 source에 따라 다양한 필드의 실제 값을
% 가져옵니다.
%
% 감을 잡으려면 첫 번째 호출 후와 두 번째 호출 후에 photoreceptors
% 구조체에 무엇이 들어 있는지 확인해 보세요.
whatCalc = 'CIE2Deg';
photoreceptors = DefaultPhotoreceptors(whatCalc);
photoreceptors.eyeLengthMM.source = 'LeGrand';
photoreceptors = FillInPhotoreceptors(photoreceptors);

%% AbsorptanceToAbsorbance 검증
%
% 이 루틴이 기대한 대로 동작하는지 간단히 확인합니다. 다른 곳에서는
% 전혀 사용하지 않고, 테스트하기에 더 좋은 곳도 없어 보이기 때문입니다.
%
% 다른 경우에는 파장 샘플링 때문에 초기 최대 흡수도(absorbance)가 1이
% 아닐 수 있고, AbsorptanceToAbsorbance가 정규화(normalize)를 수행하면
% 결과가 어긋나므로 여기서는 정규화를 생략합니다.
testAbsorbance = photoreceptors.absorbance;
testAbsorptance = photoreceptors.absorptance;
checkAbsorbance = AbsorptanceToAbsorbance(testAbsorptance, photoreceptors.nomogram.S, photoreceptors.axialDensity.bleachedValue,false);
diffs = testAbsorbance-checkAbsorbance;
if (max(abs(diffs(:))) > 1e-7)
    error('Cannot properly invert absorbance/absorptance computations');
end

%% 이 스크립트에서 사용할 공통 파장 샘플링을 정의합니다.
% 
% S는 nm 단위 파장에 대한 [start delta nsamples]입니다.
% 표준 PTB 관례입니다.
S = photoreceptors.nomogram.S;

%% XYZ 색 일치 함수(color matching functions)
load T_xyz1931
T_xyz = SplineCmf(S_xyz1931,683*T_xyz1931,S);
T_Y = T_xyz(2,:);
        
%% 광 스펙트럼을 가져옵니다. 여러 가지 예시 중에서 선택할 수 있습니다.
%
% 사용 가능한 옵션:
%  'fromTrolands'
%  'fromMonitorRadiance'
%  'fromUniformQuantalSpd'
whichInputType = 'fromTrolands';
switch (whichInputType)
    
    % troland 값과 상대 스펙트럼에서 시작합니다
    case 'fromTrolands'
        fprintf('Computing from troland value and relative spectrum\n');
        % troland 값과 종류를 지정합니다
        %
        % 종류는 'Photopic', 'Scotopic', 'JuddVos' 중 하나일 수 있습니다
        trolands = 1;
        trolandType = 'Photopic';
        switch (trolandType)
            case 'Photopic'
                fprintf('Using photopic trolands\n');
            case 'Scotopic'
                fprintf('Using scotopic trolands\n');
            case 'JuddVos'
                fprintf('Using Judd-Vos luminosity function in troland calculations\n');
            otherwise
                fprintf('Unknown troland type specified');
        end
        
        %% 동공(pupil).
        %
        % 여기서는 photoreceptors 구조체의 pupilDiameter 필드를 무시하고
        % 고정된 동공 크기로 계산합니다. 그 필드는 광도(luminance)로부터
        % 동공 지름을 추정하는 source 공식을 지정하기 위한 것입니다.
        %
        % trolands에서 시작하므로 동공 크기는 실제로 계산에 영향을 주지
        % 않아야 합니다. 다만 지정된 troland 값과 등가인 radiance를 구할
        % 때는 예외입니다.
        % 
        % 동공 지름을 다루는 방식에 대해 서로 다른 메시지를 주지 않도록
        % pupilDiameter.source 필드를 제거합니다.
        photoreceptors.pupilDiameter.value = 2;
        if (isfield(photoreceptors.pupilDiameter,'source'))
            photoreceptors.pupilDiameter = rmfield(photoreceptors.pupilDiameter,'source');
        end
        pupilAreaMm2 = pi*(photoreceptors.pupilDiameter.value/2)^2;
        
        % 전체 스펙트럼으로 변환할 때 사용할 상대 스펙트럼을
        % 지정합니다.
        %
        % 선택지:
        %  'Monochromatic'
        %  'XenonArc'
        %
        % 종류가 'Monochromatic'이면 wavelengthNm을 반드시
        % 지정해야 합니다.
        spectrumType = 'Monochromatic';
        switch (spectrumType)
            case 'Monochromatic'
                monoWavelengthNm = 550;  
                wls = SToWls(S);
                monoWavelengthIndex = find(wls == monoWavelengthNm);
                if (isempty(monoWavelengthIndex))
                    error('No sample wavelength matches desired wavelength');
                end
                spd_fromTrolands = zeros(size(wls));
                spd_fromTrolands(monoWavelengthIndex) = 1;
                fprintf('Using monochromatic %d nm light as relative spectrum\n',monoWavelengthNm);
            case 'XenonArc'
                load spd_xenonArc;
                spd_fromTrolands = SplineSpd(S_xenonArc,spd_xenonArc,S);
                clear S_xenonArc spd_xenonArc
                fprintf('Using the spectrum of a xenon arc lamp as relative spectrum\n');
            otherwise
                error('Unknown spectrum type specified');
        end
        
        % trolands를 스펙트럼 망막 조도(spectral retinal irradiance)로 다시
        % 변환합니다. 이는 지정된 동공 크기와 안구 길이에 따라 달라집니다.
		irradianceWattsPerUm2 = TrolandsToRetIrradiance(spd_fromTrolands,S,trolands, ...
			trolandType,photoreceptors.species,photoreceptors.eyeLengthMM.value);
        irradianceTrolandsCheck = RetIrradianceToTrolands(irradianceWattsPerUm2,S,trolandType, ...
            photoreceptors.species,photoreceptors.eyeLengthMM.value);
        trolandsCheck = sum(irradianceTrolandsCheck);
        fprintf('Input troland value is %0.1f, checked value is %0.1f\n',trolands,trolandsCheck);
		irradianceWattsPerUm2 = SplineSpd(S,irradianceWattsPerUm2,S);
	
		% 같은 계산을 하는 또 다른 방법입니다. 동공 크기는 상쇄되어야 하며
		% 위와 같은 답이 나와야 합니다. 이 방법은 부산물로 자극의 radiance를
		% 계산해 주는데, 아래의 일반적인 출력값 중 일부에 유용합니다.
        luminanceCdM2FromTrolands = TrolandsToLum(trolands,pupilAreaMm2);
		radianceWattsPerM2Sr = LumToRadiance(spd_fromTrolands,S,luminanceCdM2FromTrolands,trolandType); 
        photopicLuminanceCdM2 = T_Y*radianceWattsPerM2Sr;
		irradianceWattsCheck = RadianceToRetIrradiance(radianceWattsPerM2Sr,S,pupilAreaMm2,photoreceptors.eyeLengthMM.value);
		figure(1); clf; hold on
		set(plot(SToWls(S),irradianceWattsPerUm2,'r'),'LineWidth',2);
		set(plot(SToWls(S),irradianceWattsCheck,'k'),'LineWidth',2);
		set(title('Check of trolands to irradiance calculation'),'FontSize',14);
		set(xlabel('Wavelength (mm)'),'FontSize',14);
		set(ylabel('Irradiance'),'FontSize',14);
        
        % 단색광인 경우 망막 조도를 W&S 2판 105쪽, 식 2.4.4에 있는 직접
        % 공식과 비교해 확인할 수 있습니다. 다만 Makous가 1997년 JOSA 논문에서
        % 지적했듯이, 이 식들은 양자 변환(quantal conversion)의 분자에
        % 파장 인자가 빠져 있습니다.
        %
        % 이는 'Photopic'과 'Scotopic' trolands에서만 동작합니다.
        %
        % 이 계산에는 암묵적인 안구 길이가 있습니다. LeGrand 모델 안구
        % 길이를 사용하면 아래 본문에서 수행하는 더 일반적인 계산과 잘
        % 일치합니다.
        %
        % Makous (1997), JOSA A, 14, p. 2331은 1 scotopic troland에 대해
        % 5.44 quanta/[um2-sec], 1 photopic troland에 대해 14.65
        % quanta/[um2-sec]의 망막 조도를 제시하며, 계산 파장은 510 nm로
        % 명시되어 있습니다. 여기서 여러 방식으로 계산하면 5.442
        % (scotopic, 일치)와 26.85 (photopic, 불일치)가 나옵니다. 하지만
        % 550 nm에서 이 코드는 14.64 quanta/[um2-sec]를 내는데, 제시된
        % 14.65와 꽤 가까워서 Makous의 값이 실제로는 550 nm에 가까운
        % 파장에 대한 것이라고 생각하게 됩니다. 논문 본문의 설명과
        % 다르더라도 photopic 계산에는 그런 파장이 더 일반적일 것입니다.
        %
        % Makous 논문의 표 3과 표 4에도 오류가 있으며, 수정된 값은
        % Makous (2004), Scotopic vision, In The Visual Neurosciences,
        % Werner and Chalupa (eds)의 표 3과 표 2에 있습니다. 두 곳 모두
        % 두 표를 계산할 때 사용한 파장은 명시되지 않은 것으로 보입니다.
        if (strcmp(spectrumType,'Monochromatic'))
            switch (trolandType)
                case 'Photopic'
                    load T_xyz1931;
                    T_vLambda = SplineCmf(S_xyz1931,T_xyz1931(2,:),S);
                    clear T_xyz1931 S_xyz1931
                    magicFactorE = 5.261e-12;
                    magicFactorQ = 2.649e13;                  
                case 'Scotopic'
                    load T_rods;
                    T_vLambda = SplineCmf(S_rods,T_rods,S);
                    magicFactorE = 2.114e-12;
                    magicFactorQ = 1.064e13;
            end
        end
        if (strcmp(spectrumType,'Monochromatic'))
            switch (trolandType)
                case {'Photopic','Scotopic'}
                    irradianceDirectWattsPerMm2Check = magicFactorE*trolands/T_vLambda(monoWavelengthIndex);
                    irradianceDirectQuantaPerMm2SecCheck = 1e-9*monoWavelengthNm*magicFactorQ*trolands/T_vLambda(monoWavelengthIndex);
                    fprintf('Retinal irradiance in area units computed from from trolands via Wyszecki and Stiles formulae\n');
                    fprintf('\t%0.4g Watts/mm2\n\t%0.4g quanta/[mm2-sec]\n',sum(irradianceDirectWattsPerMm2Check),sum(irradianceDirectQuantaPerMm2SecCheck));
            end
        end
        
	% radiance 측정값에서 시작합니다. 값은 툴박스의 기본 캘리브레이션
	% 파일에서 가져옵니다.
	case 'fromMonitorRadiance'
		% 광원의 radiance를 불러옵니다. 모니터의 흰색(white)을 사용합니다.
		% 원래 단위는 watts/sr-m^2-wlinterval입니다.
		cal = LoadCalFile('PTB3TestCal');
        
        % BrainardLabToolbox와 CalStruct 객체 지원이 있으면 그것을 사용합니다.
        % 없다면 cal 구조체 필드에 직접 접근하는 예전 방식을 사용합니다.
        % 판단 기준은 ObjectToHandleCalOrCalStruct() 루틴의 존재 여부입니다.
        if (exist('ObjectToHandleCalOrCalStruct','file'))
            [calStructOBJ, inputArgIsACalStructOBJ] = ObjectToHandleCalOrCalStruct(cal); clear 'cal';
            P_device = calStructOBJ.get('P_device');
            S_device = calStructOBJ.get('S');
            radianceWattsPerM2Sr = SplineSpd(S_device,sum(P_device,2),S);
        else
            P_device = cal.P_device;
            S_device = cal.S_device;
        end
        radianceWattsPerM2Sr = SplineSpd(S_device,sum(P_device,2),S);
        clear S_device P_device

		% 망막 조도를 구하는 데 필요한 동공 면적을 찾습니다. photoreceptors
		% 구조체에 지정된 알고리즘에 따라 자극의 광도(luminance)를 기준으로
		% 동공 면적을 계산합니다.
		theXYZ = T_xyz*radianceWattsPerM2Sr; theLuminance = theXYZ(2);
        if (isfield(photoreceptors.pupilDiameter,'value'))
            pupilAreaMm2 = pi*(photoreceptors.pupilDiameter.value/2).^2;
        else
            [nil,pupilAreaMm2] = PupilDiameterFromLum(theLuminance,photoreceptors.pupilDiameter.source);
        end
        photopicLuminanceCdM2 = T_Y*radianceWattsPerM2Sr;
		
		% 광원의 radiance를 망막 조도로 변환하고 양자 단위로 바꿉니다.
		irradianceWattsPerUm2 = RadianceToRetIrradiance(radianceWattsPerM2Sr,S, ...
			pupilAreaMm2,photoreceptors.eyeLengthMM.value);

	% 이 광원과 몇 가지 매개변수 조정은 Brian Wandell이 자신의 계산 코드
	% 출력과 맞추기 위해 제시한 매개변수화에 맞춘 것입니다. photoreceptors
	% 구조체를 조작하는 부분도 참고하세요. Wandell은 L, M, S 원뿔의
	% 이성질체화/cone-sec를 각각 16.5, 12.68, 2.27로 추정하는데, 여기서
	% 얻는 값과 매우 가깝습니다.
	case 'fromUniformQuantalSpd',
		% 에너지 단위의 각막 원뿔 민감도를 불러와 양자 민감도로 변환하고
		% 지정된 최대 흡수율(peak absorptance)을 설정합니다.
		%
		% photoreceptors 구조체의 isomerizationAbsorptance를 덮어쓰면
		% 이성질체화 계산은 동작하지만, 위에서 호출한 FillInPhotoreceptors가
		% 생성한 값으로 수행되는 흡수(absorption) 계산은 동작하지 않습니다.
		% 툴박스 코드에서 권장하는 계산 경로는 아니지만, Wandell의
		% 매개변수화에 맞추기 위해 여기서는 이렇게 합니다.
		load T_cones_ss2; T_cones = T_cones_ss2; S_cones = S_cones_ss2;
		% load T_cones_ss10; T_cones = T_cones_ss10; S_cones = S_cones_ss10;
		% load T_cones_smj; T_cones = T_cones_smj; S_cones = S_cones_smj;
		% load T_cones_sp; T_cones = T_cones_sp; S_cones = S_cones_sp;
        
		peakIsomerizationEfficiency = [0.27 0.23 0.07]';
		T_cones = SplineCmf(S_cones,QuantaToEnergy(S_cones,T_cones')',S);
		T_cones(1,:) = T_cones(1,:)/max(T_cones(1,:));
		T_cones(2,:) = T_cones(2,:)/max(T_cones(2,:));
		T_cones(3,:) = T_cones(3,:)/max(T_cones(3,:));
		T_cones = diag(peakIsomerizationEfficiency)*T_cones;
		photoreceptors.isomerizationAbsorptance = T_cones;

		% 분광적으로 균일한 spd(양자 단위)를 만들고 에너지 단위로
		% 변환합니다.
		uniformSpd = QuantaToEnergy(S,ones(S(3),1));

		% 1 cd/m2에 해당하는 radiance로 정규화합니다.
		normConst = T_Y*uniformSpd;
		radianceWattsPerM2Sr = uniformSpd/normConst;
        photopicLuminanceCdM2 = T_Y*radianceWattsPerM2Sr;

		% 동공 면적 1 mm2에 해당하는 동공 지름과 광수용체 수집 면적
		% 4 mm2에 해당하는 지름을 설정합니다. 안구 길이는 17 mm로 설정합니다.
		photoreceptors.pupilDiameter.value = 2*sqrt(1/pi);
		pupilAreaMm2 = pi*(photoreceptors.pupilDiameter.value/2)^2;
		photoreceptors.ISdiameter.value = [2*sqrt(4/pi) 2*sqrt(4/pi) 2*sqrt(4/pi)]';
		photoreceptors.eyeLengthMM.value = 17;
		irradianceWattsPerUm2 = RadianceToRetIrradiance(radianceWattsPerM2Sr,S,pupilAreaMm2,photoreceptors.eyeLengthMM.value );
end

%% 다른 눈 매개변수가 주어졌을 때 radiance와 등가인 많은 양들을 출력합니다.
radianceWattsPerCm2Sr = (10.^-4)*radianceWattsPerM2Sr;
radianceQuantaPerCm2SrSec = EnergyToQuanta(S,radianceWattsPerCm2Sr);
degPerMm = RetinalMMToDegrees(1,photoreceptors.eyeLengthMM.value);
irradianceWattsPerUm2Check = RadianceToRetIrradiance(radianceWattsPerM2Sr,S,pupilAreaMm2,photoreceptors.eyeLengthMM.value);
if (any(abs(irradianceWattsPerUm2 - irradianceWattsPerUm2Check) > 1e-10))
    error('Back computation of retinal irradiance from radiance does not check');
end
irradianceScotTrolands = RetIrradianceToTrolands(irradianceWattsPerUm2, S, 'Scotopic', [], num2str(photoreceptors.eyeLengthMM.value));
irradiancePhotTrolands = RetIrradianceToTrolands(irradianceWattsPerUm2, S, 'Photopic', [], num2str(photoreceptors.eyeLengthMM.value));
irradianceQuantaPerUm2Sec = EnergyToQuanta(S,irradianceWattsPerUm2);
irradianceWattsPerCm2 = (10.^8)*irradianceWattsPerUm2;
irradianceQuantaPerCm2Sec = (10.^8)*irradianceQuantaPerUm2Sec;
irradianceQuantaPerMm2Sec = (10.^-2)*irradianceQuantaPerCm2Sec;
irradianceQuantaPerUm2Sec = (10.^-6)*irradianceQuantaPerMm2Sec;
irradianceQuantaPerDeg2Sec = (degPerMm^2)*irradianceQuantaPerMm2Sec;

% 광수용체 구조체 정보를 출력합니다
fprintf('\n');
PrintPhotoreceptors(photoreceptors);
fprintf('\n');

% 복사량(radiometric) 정보
fprintf('Luminance %0.3f cd/m2\n',photopicLuminanceCdM2);
fprintf('Stimulus retinal irradiance %0.4g (%0.1f log10) watts/cm2\n',sum(irradianceWattsPerCm2),log10(sum(irradianceWattsPerCm2)));
fprintf('Stimulus retinal irradiance %0.4g (%0.1f log10) watts/mm2\n',1e-2*sum(irradianceWattsPerCm2),log10(sum(irradianceWattsPerCm2)));
fprintf('Stimulus retinal irradiance %0.4g (%0.1f log10) quanta/[cm2-sec]\n',sum(irradianceQuantaPerCm2Sec),log10(sum(irradianceQuantaPerCm2Sec)));
fprintf('Stimulus retinal irradiance %0.4g (%0.1f log10) quanta/[mm2-sec]\n',sum(irradianceQuantaPerMm2Sec),log10(sum(irradianceQuantaPerMm2Sec)));
fprintf('Stimulus retinal irradiance %0.4g (%0.1f log10) quanta/[um2-sec]\n',sum(irradianceQuantaPerUm2Sec),log10(sum(irradianceQuantaPerUm2Sec)));
fprintf('Stimulus retinal irradiance %0.4g (%0.1f log10) quanta/[deg2-sec]\n',sum(irradianceQuantaPerDeg2Sec),log10(sum(irradianceQuantaPerDeg2Sec)));
fprintf('\n');
        
%% quanta/[sec-um^2-wlinterval] 단위로 망막 조도를 구합니다
irradianceQuanta = EnergyToQuanta(S,irradianceWattsPerUm2);
figure(2); clf; set(gcf,'Position',[100 400 700 300]);
subplot(1,2,1); hold on
set(plot(SToWls(S),irradianceQuanta,'r'),'LineWidth',2);
set(title('Light Spectrum'),'FontSize',14);
set(xlabel('Wavelength (nm)'),'FontSize',12);
set(ylabel('Quanta/sec-um^2-wlinterval'),'FontSize',12);

%% 툴박스 함수로 실제 계산을 수행합니다
[isoPerConeSec,absPerConeSec,photoreceptors] = ...
	RetIrradianceToIsoRecSec(irradianceWattsPerUm2,S,photoreceptors);

% 양자 단위로 표현한 유효 광수용체 민감도를 이성질체화 확률로 보여 주는
% 그래프를 그립니다.
subplot(1,2,2); hold on
set(plot(SToWls(S),photoreceptors.isomerizationAbsorptance(1,:),'r'),'LineWidth',2);
set(plot(SToWls(S),photoreceptors.isomerizationAbsorptance(2,:),'g'),'LineWidth',2);
set(plot(SToWls(S),photoreceptors.isomerizationAbsorptance(3,:),'b'),'LineWidth',2);
set(title('Isomerization Absorptance'),'FontSize',14);
set(xlabel('Wavelength (nm)'),'FontSize',12);
set(ylabel('Probability'),'FontSize',12);
axis([300 800 0 1]);

% 계산을 요약하는 표를 출력합니다.
fprintf('***********************************************\n');
fprintf('Isomerization calculations for living human retina\n');
fprintf('\n');
fprintf('Photoreceptor Type             |\t       L\t       M\t     S\n');
fprintf('______________________________________________________________________________________\n');
fprintf('\n');
if (isfield(photoreceptors.nomogram,'lambdaMax'))
    fprintf('Lambda max                     |\t%8.1f\t%8.1f\t%8.1f\t nm\n',photoreceptors.nomogram.lambdaMax);
end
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

% 다른 곳에서 사용할 수 있도록 광수용체 민감도를 파일로 덤프할 수 있게 합니다.
% 이 용도에는 에너지 민감도가 필요합니다
% switch (whatCalc)
%     % Dog receptors (L, S, rod) in energy units, normalized to max of 1.
%     case 'LivingDog'
%         T_dogrec = EnergyToQuanta(S,photoreceptors.isomerizationAbsorptance')';
%         for i = 1:3
%             T_dogrec(i,:) = T_dogrec(i,:)/max(T_dogrec(i,:));
%         end
%         S_dogrec = S;
%         save T_dogrec T_dogrec S_dogrec
%     otherwise
% end

