clc;clear all;close all;rng default;warning off;
tic;
N=500;   % Number Of Nodes
P=randi([1,N],N,2); %%Node Position
V=randi([1,N],10,1);  %Random Source Node Selection
BS=[350,520]; %% Base Station (Receiver)
P=[P;BS];
figure;

plot(P(:,1),P(:,2),'or','MarkerFaceColor','r');hold on;
plot(BS(:,1),BS(:,2),'^k','MarkerSize',12,'MarkerFaceColor','k')
xlim([0 500])
ylim([0 550])
set(gca,'FontName','Times New Roman','FontWeight','Bold','FontSize',14)
%% Zebra Hunt Optimization algorithm for identified the Optimal Best Path
[Pa,Fitt,Bytes,E,RecBytes,Throughput,packetSizes]=ZHA(P,V,N);
%% link quality estimation is evaluated for the identified optimal best paths for the selection of the best path 
[ShortestPath]=LinkQualityEstimation(Pa);
for i=1:length(ShortestPath)
figure;
plot(P(:,1),P(:,2),'or','MarkerFaceColor','r');hold on;
plot(BS(:,1),BS(:,2),'^k','MarkerSize',12,'MarkerFaceColor','k')
plot(P(ShortestPath{i},1),P(ShortestPath{i},2),'--b','LineWidth',2);
xlim([0 500]);
ylim([0 550]);
set(gca,'FontName','Times New Roman','FontWeight','Bold','FontSize',14)
end
%% Huffman forward error code (FEC) 
%limited number of errors in transmitted data without the need for retransmission reduces the data redundancy
message=char(randi([65 90],1,10));  %Random Message Generation
generatepolynomial=bitget(5, 1); 
[symbols,probability] = char_hist(message);
huffmanTree = Huffman(symbols, probability); %For Transmitting Data Into Forward Direction
[CRC_ERR] = CRC(message, generatepolynomial);
SimulationTime=toc;
