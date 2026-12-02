%link quality estimation is evaluated for the identified optimal best paths for the selection of 
% the best path that reduces the data retransmission
function [ShortestPath]=LinkQualityEstimation(Pa)
RoutingData=Pa;  %% Receive the Routing Data
for i=1:length(RoutingData)
    Node(i)=numel(RoutingData{i});  %List all the nodes that are 1 hop count less than the current node
    [K,m]=min(Node);
    values_to_find = K;            %choose the node in the list that have largest value of m/k.
    indices = ismember(Node, values_to_find);
    ShortestPath=RoutingData(indices); %Broadcast the routing Data
end


