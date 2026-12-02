
function[Pa,Fitt,Bytes,E,RecBytes,Throughput,packetSizes]= CBRACO(PN,V,N)
%% Problem Definition

model=CreateModel();

CostFunction=Fitness(N);

nVar=model.n;

%% ACO Parameters

MaxIt=500;      % Maximum Number of Iterations

nAnt=50;        % Number of Ants (Population Size)

Q=1;

tau0=10;        % Initial Phromone

alpha=0.3;      % Phromone Exponential Weight

rho=0.1;        % Evaporation Rate


%% Initialization

tau=tau0*ones(model.m,nVar);

BestCost=zeros(MaxIt,1);    % Array to Hold Best Cost Values

% Empty Ant
empty_ant.Tour=[];
empty_ant.Cost=[];

% Ant Colony Matrix
ant=repmat(empty_ant,nAnt,1);

% Best Ant
BestSol.Cost=inf;


%% ACO Main Loop

for it=1:MaxIt
    
    % Move Ants
    for k=1:nAnt
        
        ant(k).Tour=[];
        
        for l=1:nVar
            
            P=tau(:,l).^alpha;
            
            P(ant(k).Tour)=0;
            
            P=P/sum(P);
            
            j=RouletteWheelSelection(P);
            
            ant(k).Tour=[ant(k).Tour j];
            
        end
        
        ant(k).Cost = Fitness(N);
        
        if ant(k).Cost<BestSol.Cost
            BestSol=ant(k);
        end
        
    end
    
    % Update Phromones
    for k=1:nAnt
        
        tour=ant(k).Tour;
        
        for l=1:nVar
            
            tau(tour(l),l)=tau(tour(l),l)+Q/ant(k).Cost;
            
        end
        
    end
    
    % Evaporation
    tau=(1-rho)*tau;
    
    % Store Best Cost
    BestCost(it)=BestSol.Cost;


[Fitt,Bytes,E,RecBytes,Throughput,packetSizes]=Fitness(N);
end
    Q= Dist_Find(PN,V);
    for i = 1:numel(Q)
    current_Q = Q{i};
    [~, Pa{i}] = ismember(current_Q, PN, 'rows');
end

