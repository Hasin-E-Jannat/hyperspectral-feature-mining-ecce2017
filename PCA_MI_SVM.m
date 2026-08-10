clc;
clear all;
close all;
I=imread('92AV3C.tif');
figure(4),
%subplot(3,3,1)
colormap(gray), imagesc(I(:,:,1));
title('Original image')
[r, c, b]=size(I);
m=r*c;

reshapeI=reshape(I,r*c, b);

%figure(1),plot(reshapeI(:,1), reshapeI(:,2),'.');
corln=corr(double(reshapeI));

meanI = mean(reshapeI);
adjusted = bsxfun(@minus,double(reshapeI),meanI);
%figure(3),plot(adjusted(:,1), adjusted(:,2),'.');
%[COEFF SCORE LATENT] = princomp(adjusted);
%variance=cumsum(var(SCORE)) / sum(var(SCORE))

CV=cov(adjusted);


subplot(3,3,2)
colormap(gray), imagesc(corln(:,:));
title('Correlation');

[eigVector,eigValue]=eig(CV,'nobalance');
[eigValue,idx] = sort(diag(eigValue));

eigValue = eigValue(end:-1:1);

eigVector = eigVector(:,idx(end:-1:1));

POV=(eigValue*100)/sum(eigValue);
subplot(3,3,3)
bar(log(POV),log(eigValue));
xlabel('Parcentage of variance');
ylabel('log(Eigen value)');


subplot(3,3,4)
plot(log(idx),log(eigValue),'.');
xlabel('index');
ylabel('log(Eigen value)');
title('LEV graph');


cmeig = (cumsum(eigValue)*100)/(sum(eigValue));
subplot(3,3,5)
plot(log(idx),log(cmeig),'.');
xlabel('PC');
ylabel('cumulative variance(%)');
title('Cumulative variance explained');


prefinal= eigVector'*adjusted';
final=prefinal';
Ipca = bsxfun(@plus,meanI,final);

Ipca_norm=zeros(m,b);
for i=1:220
    Ipca_norm(:,i)=((Ipca(:,i)-min(Ipca(:,i)))/(max(Ipca(:,i))-(min(Ipca(:,i))))*255);
end


Ipca_norm=uint8(Ipca_norm);
Ipca_norm=reshape(Ipca_norm, r, c, b);


subplot(3,3,6)
colormap(gray), imagesc(Ipca_norm(:,:,1));
title('PC1')
subplot(3,3,7)
colormap(gray), imagesc(Ipca_norm(:,:,2));
title('PC2')
subplot(3,3,8)
colormap(gray), imagesc(Ipca_norm(:,:,3));
title('PC3')
subplot(3,3,9)
colormap(gray), imagesc(Ipca_norm(:,:,4));
title('PC4')
%%sample
%sample1=Ipca_norm(:,:,1:20);
%sampleCorn=sample1(33:40,35:44,:);
%[r c b]=size(sampleCorn);
%sampleCorn=reshape(sampleCorn,r*c,b);


%sampleWoods=sample1(31:37,101:110,:);
%[r c b]=size(sampleWoods);
%sampleWoods=reshape(sampleWoods,r*c,b);

%sampleSoybean=sample1(104:112,33:42,:);
%[r c b]=size(sampleSoybean);
%sampleSoybean=reshape(sampleSoybean,r*c,b)


%% mutual information
load sample1.txt
data=sample1(:,3:end);


c1 = sample1(:,1);
%C = cell(length(sample1(:,1)),1);

[n m] = size(c1);

H_classlabel = zeros(1,m);
%normLabel = c1 - min(c1(:));
%normLabel = normLabel ./ max(normLabel(:));


for Column = 1:m
    Alphabet = unique(c1(:,Column));
    Frequency = zeros(size(Alphabet));
    for symbol = 1:length(Alphabet)
        Frequency(symbol) = sum(c1(:,Column) == Alphabet(symbol));
    end
    P = Frequency / sum(Frequency);
    H_classlabel(Column) = -sum(P .* log2(P));
end

figure,
subplot(2,2,1)
bar( Alphabet,Frequency)
xlabel('Class Label');
ylabel('Frequency');
title('Class Label histogram');

[n1, m1] = size(data);

H_sample = zeros(1,m);

%normData = data - min(data(:));
%normData = normData ./ max(normData(:))

for Column = 1:m1
    Alphabet1 = unique(data(:,Column));
    Frequency1 = zeros(size(Alphabet1));
    for symbol = 1:length(Alphabet1)
        Frequency1(symbol) = sum(data(:,Column) == Alphabet1(symbol));
    end
    P1 = Frequency1 / sum(Frequency1);
    H_sample(Column) = -sum(P1 .* log2(P1));
end

subplot(2,2,2)
bar( Alphabet1,Frequency1)
xlabel('Pixel value');
ylabel('Frequency');
title('Sample histogram');



mi=zeros(1,m1);
for i=1:m1
    indrow = double(c1(:)) + 1;
    indcol = double(data(:,i)) + 1;
    jointHistogram = accumarray([indrow indcol], 1);
    jointProb = jointHistogram / numel(indrow);
    
    indNoZero = jointHistogram ~= 0;
    jointProb1DNoZero = jointProb(indNoZero);
    %mi(i)=(sum(jointProb1DNoZero))*(log2(sum(jointProb1DNoZero)/sum(P1)*sum(P)));
    
    jointEntropy = -sum(jointProb1DNoZero.*log2(jointProb1DNoZero));
    mi(i)=H_sample(i)+ H_classlabel-jointEntropy;
end

[sizePx,~]=size(P1);
[sizePxy,~]=size(jointProb1DNoZero);

mi
cumMI=(cumsum(mi))/sum(mi);
pc=1:m1;
subplot(2,2,3)
plot(pc,mi)
grid on;
xlabel('Principal component');
ylabel('mutual information');
title('Mutual information between class label and principal component');


[spam, idx]=sort(mi(:), 'descend');
mi_pc=idx(1:10)'

%%svm
data_svm=zeros(n,10);
for i=1:10
    data_svm(:,i)=data(:, mi_pc(i));
end

cornnotill=0;
woods=0;
soybeans=0;

%c1 = sample1(:,1);
C = cell(length(sample1(:,1)),1);

for i=1:length(sample1(:,1))
    if(c1(i,1)==1)
        C{i}='Corn-notill';
        cornnotill=cornnotill+1;
    end
    if(c1(i,1)==2)
        C{i}='Woods';
        woods=woods+1;
    end
    if(c1(i,1)==3)
        C{i}='Soybean-min';
        soybeans=soybeans+1;
    end
    %if(c1(i,1)==4)
    %     C{i}='Grass';
    %      sample4=sample4+1;
    %end
end
cornnotill;
woods;
soybeans;


group=grp2idx(C);




p=0.5;
[Train, Test]=crossvalind('Holdout',C,p);
TrainingSample=data_svm(Train,:);
TrainingLabel=C(Train,1);
TestSample=data_svm(Test,:);
TestLabels=C(Test,1);
%%number of sample
Train_cornnotill=0;
Train_woods=0;
Train_soybeans=0;

for i=1:length(TestLabels(:,1))
    if (strcmp(TestLabels{i},'Corn-notill')==0)
        Train_cornnotill=Train_cornnotill+1;
    end
    if (strcmp(TestLabels{i},'Woods')==0)
        Train_woods=Train_woods+1;
    end
    if (strcmp(TestLabels{i},'Soybeans')==0)
        Train_soybeans=Train_soybeans+1;
    end
    
    
end


Train_cornnotill;
Train_woods;
Train_soybeans;

numClass=max(group);
DM=zeros(numClass,sum(Test));
sum=0;
numPair=0;
subptl=0;
figure,

for i=1:numClass
    
    gamma=2.^(-5:0.1:5);
    cost=2.^(-5:0.1:5);
    for j=i+1:numClass
        inij=(grp2idx(TrainingLabel)==i)|(grp2idx(TrainingLabel)==j);
        TrainingSampleij=TrainingSample(inij,:);
        TrainingLabelij=TrainingLabel(inij,:);
        
        testij=(grp2idx(TestLabels)==i)|(grp2idx(TestLabels)==j);
        TestSampleij=TestSample( testij,:);
        TestLabelij=TestLabels(testij,:);
        
        numFolds=10;
        indices = crossvalind('Kfold',TrainingLabelij,numFolds);
        
        for f=1:length(cost)
            for l=1:length(gamma)
                
                
                for k=1:numFolds
                    TestingFoldSample=TrainingSampleij(indices==k,:);
                    TrainingFoldSample=TrainingSampleij(indices~=k,:);
                    TrainingFoldLabel=TrainingLabelij(indices~=k,:);
                    svmStruct1=svmtrain(TrainingFoldSample,TrainingFoldLabel,'showplot',0,...
                        'kernel_function','rbf','rbf_sigma',gamma(l), 'boxconstraint',cost(f));
                    outLabel1(indices==k,1)=svmclassify(svmStruct1,TestingFoldSample,'showplot',0);
                end
                n=length(TrainingLabelij(:,1));
                accFold(f,l)=mean(grp2idx(outLabel1(1:n,1))==grp2idx(TrainingLabelij));
            end
        end
        [maxCol, Icol]=max(accFold,[],1);
        [m, Irow]=max(maxCol,[],2);
        bestGamma=gamma(Irow);
        %sigma=sqrt(best_gamma);
        bestC=cost(Icol(Irow));
        
        %[BestSigma, BestC]=BestParametersRBF(TrainingSample, ...
        %    TrainingLabel,sigma,CC,indices,numFolds);
        subptl=subptl+1;
        subplot(2,2,subptl);
        svmStruct=svmtrain(TrainingSampleij(:,1:2),TrainingLabelij,'showplot',true,'kernel_function','rbf','rbf_sigma',bestGamma,...
            'boxconstraint',bestC);
        
        outLabel=svmclassify(svmStruct, TestSampleij(:,1:2),'showplot',true);
        
        sprintf('For Class %d-%d',i,j)
        Accuracy=mean(grp2idx(outLabel)==grp2idx(TestLabelij))*100
        
        %[Confusion,order] = confusionmat( grp2idx(outLabel),grp2idx(TestLabelij))
        % figure(i),
        %plotconfusion(grp2idx(outLabel(1:5,1)),grp2idx(TestLabelij(1:5,1)));
        numPair=numPair+1;
        sum=sum+Accuracy;
        %   rowIn=grp2idx(outLabel);
        %   colIn=(1:1:sum(Test))';
        %   linearInd=sub2ind([numClass sum(Test)],rowIn,colIn);
        
        %   DM(linearInd)=DM(linearInd)+1;
    end
end


%%performance
%[~,outLabel]=max(DM);
%accuracy=mean(grp2idx(outLabel)==grp2idx(TestLabels))*100;
avg_acc_allpair=sum/numPair

figure,

subplot(4,4,1)
colormap(gray), imagesc(Ipca_norm(:,:,1));
title('PC1')
subplot(4,4,2)
colormap(gray), imagesc(Ipca_norm(:,:,3));
title('PC3')
subplot(4,4,3)
colormap(gray), imagesc(Ipca_norm(:,:,6));
title('PC6')
subplot(4,4,4)
colormap(gray), imagesc(Ipca_norm(:,:,5));
title('PC5')
subplot(4,4,5)
colormap(gray), imagesc(Ipca_norm(:,:,17));
title('PC17')
subplot(4,4,6)
colormap(gray), imagesc(Ipca_norm(:,:,2));
title('PC2')
subplot(4,4,7)
colormap(gray), imagesc(Ipca_norm(:,:,4));
title('PC4')
subplot(4,4,8)
colormap(gray), imagesc(Ipca_norm(:,:,10));
title('PC10')
subplot(4,4,9)
colormap(gray), imagesc(Ipca_norm(:,:,8));
title('PC8')
subplot(4,4,10)
colormap(gray), imagesc(Ipca_norm(:,:,19));
title('PC19')