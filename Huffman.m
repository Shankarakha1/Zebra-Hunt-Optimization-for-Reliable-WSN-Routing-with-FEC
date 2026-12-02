function huffmanTree = Huffman(symbols, weights)
    % Get the number of symbols
    n = length(symbols);
    
    % Initialize an array to store nodes corresponding to each symbol
    nodes = cell(1, n);
    
    % Create individual nodes for each symbol with their respective weights
    for i = 1:n
        nodes{i} = Node(symbols(i), weights(i));
    end
    
    % Initialize two queues to store nodes during Huffman tree construction
    queue1 = nodes;
    queue2 = {};
    
    % Construct the Huffman tree
    while length(queue1) + length(queue2) > 1
        % Dequeue the two nodes with the lowest weight
        
        % Dequeue the first node
        if isempty(queue1)
            node1 = queue2{1};
            queue2 = queue2(2:end);
        elseif isempty(queue2)
            node1 = queue1{1};
            queue1 = queue1(2:end);
        else
            % Compare the weights of the first nodes in both queues
            if queue1{1}.weight < queue2{1}.weight
                node1 = queue1{1};
                queue1 = queue1(2:end);
            else
                node1 = queue2{1};
                queue2 = queue2(2:end);
            end
        end
        
        % Dequeue the second node
        if isempty(queue1)
            node2 = queue2{1};
            queue2 = queue2(2:end);
        elseif isempty(queue2)
            node2 = queue1{1};
            queue1 = queue1(2:end);
        else
            % Compare the weights of the first nodes in both queues
            if queue1{1}.weight < queue2{1}.weight
                node2 = queue1{1};
                queue1 = queue1(2:end);
            else
                node2 = queue2{1};
                queue2 = queue2(2:end);
            end
        end
        
        % Create a new internal node
        newNode = Node([], node1.weight + node2.weight);
        newNode.leftChild = node1;
        newNode.rightChild = node2;
        node1.parent = newNode;
        node2.parent = newNode;
        
        % Enqueue the new node into the second queue
        queue2{end+1} = newNode;
    end
    
    % The remaining node is the root node of the Huffman tree
    huffmanTree = queue2{1};
end
