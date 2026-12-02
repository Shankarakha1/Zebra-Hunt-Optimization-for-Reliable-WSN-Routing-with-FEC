function [Pa,Fitt,Bytes,E,RecBytes,Throughput,packetSizes]=FRTMSC(P,V,N)
%% Initialization
data=V; 
numClusters = 5; % Number of clusters
maxIterations = 100; % Maximum iterations 
tolerance = 1e-4; % Tolerance for convergence
fitnessScores = zeros(maxIterations, 1); % Store fitness scores
bestCentroids = []; % Store best centroids
bestLabels = []; % Store best labels
bestFitness = Inf; % Initialize with a high value

for iter = 1:maxIterations
    % Randomly initialize centroids
    centroids = datasample(data, numClusters, 'Replace', false);
    
    % K-means clustering
    for kmeansIter = 1:maxIterations
        % Calculate distances
        distances = pdist2(data, centroids);
        
        % Assign data points to clusters
        [~, clusterIndices] = min(distances, [], 2);
        
        % Update cluster centroids
        oldCentroids = centroids;
        for k = 1:numClusters
            clusterPoints = data(clusterIndices == k, :);
            centroids(k, :) = mean(clusterPoints);
        end
                centroidChanges = sqrt(sum((centroids - oldCentroids).^2, 2));
        if all(centroidChanges < tolerance)
            break; % Stop iterations if centroids do not change much
        end
        fitness = Fitness(N);
        
        % Store best centroids and labels
        if kmeansIter == 1 || fitness < bestFitness
            bestFitness = fitness;
            bestCentroids = centroids;
            bestLabels = clusterIndices;
        end
    end
    fitnessScores(iter) = bestFitness; 
end
[Fitt,Bytes,E,RecBytes,Throughput,packetSizes]=Fitness(N);

Q= Dist_Find(P,V);
    for i = 1:numel(Q)
    current_Q = Q{i};
    [~, Pa{i}] = ismember(current_Q, P, 'rows');
end
