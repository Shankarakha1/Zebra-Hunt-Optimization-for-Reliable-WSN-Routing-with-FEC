classdef Node < handle
    properties
        symbol % Symbol associated with the node
        weight % Weight (frequency of appearance) of the symbol
        parent % Parent node
        leftChild % Left child node
        rightChild % Right child node
    end
    methods
        function obj = Node(symbol, weight)
            obj.symbol = symbol;
            obj.weight = weight;
        end
    end
end