%% selection of optimal best paths
function [Fitt,Bytes,E,RecBytes,Throughput,packetSizes]=Fitness(N)
%% Initialize Fitness Parameters
% Throughput Parameters
N=500;
T=24;S=60;
TotalTime=T*S;
ProcessingTime=TotalTime/N;
Bytes=randi([50,100],1,N);
E=randi([1 100],1,300);
R = randperm((N), 300);
RecBytes=Bytes;
RecBytes(R)=abs(Bytes(R)-E); %Received Bytes
Throughput=(RecBytes/ProcessingTime); %Throughput

% Buffer Occupy
BufferOccupy=N/ProcessingTime;

%Bandwidth
f_max=24e2;
f_min=868;
bandwidth=f_max-f_min;

%Flow Based Features
packetSizes = randi([1,2000], 1, N); 
packetCount = numel(packetSizes); 
% Calculating byte count
byteCount = sum(packetSizes); 
% Calculating burst 
burst = max(packetSizes); 
% Calculating packet flow size 
packetFlowSize = mean(packetSizes);

a=Throughput+BufferOccupy+bandwidth+packetCount+byteCount+burst+packetFlowSize;
Fitt=min(a);