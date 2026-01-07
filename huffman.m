clc;clear;
huff_fixed_prob();
function huff_fixed_prob()
symbol={'A','B','C','D'};
prob=[1/2,1/4,1/8,1/8];
nodes=num2cell(prob);
tree=symbol;
while numel(nodes)>1
    [~,idx]=sort(cell2mat(nodes));
    nodes=nodes(idx);
    tree=tree(idx);
    if nodes{1}>=nodes{2}
        mergednode={tree{1},tree{2}};
    else
        mergednode={tree{2},tree{1}};
    end
    mergedprob=nodes{1}+nodes{2};
    nodes=[{mergedprob},nodes(3:end)];
    tree=[{mergednode},tree(3:end)];
end
hufftree=tree{1};
codemap=containers.Map('KeyType','char','ValueType','char');
assigncodes(hufftree,'',codemap);
disp('huffman code:');
for i=1:length(symbol)
    fprintf('%s:%s\n',symbol{i},codemap(symbol{i}));
end
testmsg='ABCD';
encoded='';
for c=testmsg
    encoded=[encoded codemap(c)];
end
fprintf('%s\n',encoded);
decoded='';
node=hufftree;
for bit=encoded
    if bit=='0'
        node=node{1};
    else
        node=node{2};
    end
    if ischar(node)
        decoded=[decoded node];
        node=hufftree;
    end
end
fprintf('%s',decoded);
end
function assigncodes(tree,code,map)
if ischar(tree)
    map(tree)=code
else
    assigncodes(tree{1},[code '0'],map);
    assigncodes(tree{2},[code '1'],map);
end
end




                                                       
