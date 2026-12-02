function [Pa,Fitt,Bytes,E,RecBytes,Throughput,packetSizes]=RCBMRT(P,V,N)

taskIDs = 1:N; 
taskTimes = randi([1, N], 1, N); 
iterations = 100;

% Initialize variables to keep track of the cluster and processed tasks
bestRedCluster = []; % Initialize the best Red Cluster
bestRedClusterTime = Inf; % Initialize the time for the best Red Cluster

for i = 1:iterations
    % Randomly shuffle the tasks for exploration
    shuffledIndices = randperm(length(taskIDs));
    shuffledIDs = taskIDs(shuffledIndices);
    shuffledTimes = taskTimes(shuffledIndices);
    
    % Initialize variables for exploitation
    redCluster = []; % Initialize the Red Cluster
    processedTasks = []; % Initialize processed tasks list
    
    while ~isempty(shuffledIDs)
        % Find the task with the minimum remaining time
        [minTime, minIndex] = min(shuffledTimes);
        
        % Add the task to the Red Cluster
        redCluster = [redCluster, shuffledIDs(minIndex)];
        
        % Update the remaining processing times and remove the processed task
        shuffledTimes(minIndex) = [];
        shuffledIDs(minIndex) = [];
        
        % Update processed tasks
        processedTasks = [processedTasks, redCluster];
    end
        totalRedClusterTime = Fitness(N);
    
    % Compare and update the best Red Cluster
    if totalRedClusterTime < bestRedClusterTime
        bestRedCluster = redCluster;
        bestRedClusterTime = totalRedClusterTime;
    end
end
 Q= Dist_Find(P,V);
    for i = 1:numel(Q)
    current_Q = Q{i};
    [~, Pa{i}] = ismember(current_Q, P, 'rows');
    end
    [Fitt,Bytes,E,RecBytes,Throughput,packetSizes]=Fitness(N);


