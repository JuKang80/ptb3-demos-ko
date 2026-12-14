close all; clear

% 계단법(staircase) 입력
probeset    = -15:0.5:15;       % 가능한 probe 값의 집합
meanset     = -10:0.2:10;       % PSE 샘플링. probe 집합과 같지 않아도 됩니다.
slopeset    = [.5:.1:5].^2;     % 기울기(slope) 집합, 제곱 스케일(quad scale)
lapse       = 0.05;             % lapse/실수(mistake) 비율
guess       = 0.50;             % guess rate / 최소 정반응률(탐지 실험: 1/num_alternative, 변별 실험: 0)

% 일반 설정
ntrial  = 200;
qpause  = false;    % 매 반복 후 일시정지할지 여부? (아무 키나 눌러 계속)
qplot   = false;    % 각 시행 정보를 그래프로 표시할지 여부? (qpause 설정과 무관하게 이 경우에도 일시정지합니다)

% 모델 관찰자(model observer) 파라미터
qusemodel = true;   % 모델 관찰자로 반응을 얻을지 여부? false면 손으로 반응을 입력(0/1)합니다
truepse = 0;        % 변곡점(guess rate가 0이면 50%)
truedl  = 4;        % guess rate가 0이면 (75%-25% 지점)/2입니다. 일반적으로는 변곡점과 위·아래 점근선의 중간 지점을 잡고, 두 중간 지점 사이의 거리를 말합니다

% 모델 관찰자 정의. 심리측정함수(psychometric function)에는 누적 정규분포를
% 사용하며, 이 공식은 계단법이 내부적으로 사용하는 것과 동일합니다
% (계단법이 누적 가우시안을 사용하도록 설정된 경우).
if guess==0
    resp    = @(probe)  lapse/2 + (1-lapse)      *normcdf(probe,truepse,truedl/sqrt(2)/erfinv(0.5)) > rand;
else
    resp    = @(probe)   guess  + (1-lapse-guess)*normcdf(probe,truepse,truedl/sqrt(2)/erfinv(0.5)) > rand;
end


% 계단법(staircase) 인스턴스 생성. 여러 계단법을 번갈아 실행하거나
% 여러 조건을 운용하려면 조건마다 계단법을 하나씩 만드십시오.
% 복사하면 안 됩니다. 복사본은 새 계단법이 아니라 같은 인스턴스를 가리킵니다.
% 이들을 cell-array에 저장하고, 필요에 따라 조건마다 다른 설정을
% 쓸 수 있습니다.
stair = MinExpEntStair();
% 조회 테이블(lookup table)을 사용해 p값을 캐시하고 심리측정함수의
% 불필요한 평가를 피할까요? probeset과 meanset의 스텝 크기가 다르면
% 메모리를 많이 필요로 할 수 있습니다. stair.init을 호출하기 전에
% 호출하십시오.
stair.set_use_lookup_table(true);
% 옵션: 기본 누적 정규분포 대신 로지스틱(logistic)을 사용합니다.
% stair.init 전에 호출하는 것이 가장 좋습니다.
% stair.set_psychometric_func('logistic');
% 계단법 초기화
stair.init(probeset,meanset,slopeset,lapse,guess);
% 옵션: 다음 probe를 고를 때 전체 데이터 중 일부만 사용합니다.
% 사용 가능한 데이터의 비율을 지정합니다(안정성에 좋은 아이디어 - 문서 참고).
stair.toggle_use_resp_subset_prop(10,.9);
% 옵션: 첫 probe에 무작위 값을 고르는 대신
% 처음 테스트할 값을 직접 지정할 수 있습니다.
stair.set_first_value(3);

for ktrial = 1:ntrial
    % 시행(trial)
    [p,entexp,ind]  = stair.get_next_probe();      % 다음에 테스트할 probe 가져오기
    fprintf('%d, new sample point: %f\nexpect ent: %f\n', ...
        ktrial,p,entexp(ind));
    
    if qusemodel % 모델이 반응을 만들지, 아니면 직접 수동 입력할지 설정
        % 모델 관찰자로부터 관찰자 반응 얻기
        r = resp(p);
        fprintf('response: %d\n',r);
    else
        % 반응을 직접 만드십시오. 0 또는 1을 제공합니다 (실제로는
        % 0 이하 또는 0보다 큰 값이면 됩니다).
        r = input(sprintf('r(%d): ',ktrial));
        qpause = false;
    end
    stair.process_resp(r);                        % 계단법에 반응 저장
    % 시행 종료
    
    if ktrial == ntrial || qplot
        
        [m,s,loglik]    = stair.get_fit();
        [ps,rs]         = stair.get_history();
        
        figure(1);
        subplot(1,3,1);
        imagesc(exp(.5*loglik));
        set(gca,'YTick',1:4:length(slopeset));
        set(gca,'YTickLabel',slopeset(1:4:end));
        set(gca,'XTick',1:5:length(meanset));
        set(gca,'XTickLabel',meanset(1:5:end));
        title('estimated likelihood function');
        xlabel('mean (a)')
        ylabel('slope (b)')
        
        subplot(1,3,2);
        hold off;
        if ~isempty(entexp)
            plot(probeset,entexp,'k-o');
            hold on;
            plot(ps(ktrial)*[1,1],[min(entexp),max(entexp)],'r-');
        else
            plot(ps(ktrial)*[1,1],[0,1],'r-');
        end
        title('expected entropy vs probe');
        xlabel('possible probe values')
        xlim([min(probeset) max(probeset)]);
        
        subplot(1,3,3);
        pind = find(rs>0);
        nind = setdiff(1:length(ps),pind);
        plot(1:length(ps),ps,'k-',pind,ps(pind),'bo',nind,ps(nind),'ro');
        ylim([min(probeset) max(probeset)]);
        title('probe-resp history');
    end
    
    % 필요하면 일시정지
    if (ktrial ~= ntrial) && (qpause || qplot)
        pause;
    end
    
end % 시행 반복

%%% 최종 결과 표시
% [mu,sigma] = stair.get_fit();     % 누적 가우시안의 피팅 파라미터 얻기
% DL = sigma*erfinv(.5)*sqrt(2)     % sigma(표준편차)를 DL (75%-25% 지점)/2로 변환
% 계단법에서 DL을 직접 얻습니다. 참고(NB): 출력되는
% loglikelihood의 공간은 위에서 정의한 mean/slope 공간이며,
% PSE/DL 공간이 아닙니다.
[PSEfinal,DLfinal,loglikfinal]  = stair.get_PSE_DL();
finalent                        = sum(-exp(loglikfinal(:)).*loglikfinal(:));
fprintf('final estimates:\nPSE: %f\nDL: %f\nent: %f\n',PSEfinal,DLfinal,finalent);
% 실제 데이터를 오프라인으로 피팅할 때는 다음과 같은 전용 툴박스를 쓰는 것이 좋습니다:
% Prins, N & Kingdom, F. A. A. (2009) Palamedes:
% 심리물리학 데이터 분석용 MATLAB 루틴.
% http://www.palamedestoolbox.org.
% 또한 계단법은 작은 lapse rate를 가정할 때 훨씬 안정적으로 동작하지만,
% 심리측정함수를 피팅할 때는 보통 lapse rate 없이 피팅하거나,
% lapse rate를 자유 파라미터로 두고 피팅합니다(피험자 간에만 다를 수 있고,
% 각 피험자 안의 조건 간에는 다르지 않음).

figure(2);
imagesc(exp(.5*loglikfinal));
set(gca,'YTick',1:4:length(slopeset));
set(gca,'YTickLabel',slopeset(1:4:end));
set(gca,'XTick',1:5:length(meanset));
set(gca,'XTickLabel',meanset(1:5:end));
xlabel('$\mu$','interpreter','latex')
switch stair.get_psychometric_func()
    case 'cumGauss'
        title('estimated likelihood function - cumulative Gaussian')
        ylabel('$\sigma$','interpreter','latex')
    case 'logistic'
        title('estimated likelihood function - logistic')
        ylabel('$s$','interpreter','latex')
end
