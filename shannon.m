clc;clear;
function shannon()
symbols={'A','B','C','D','E'};
prob=[1/8,1/16,3/16,1/4,3/8];
[prob_sort,idx]=sort(prob,'descend');
symbols_sort=symbols(idx);
cum_prob=zeros(1,length(prob));
cum_prob(1)=0;
for i=2:length(prob)
    cum_prob(i)=cum_prob(i-1)+prob_sort(i);
end
codemap=containers.Map('KeyType','char','ValueType','char');
for i=1:length(prob)
    p=prob_sort(i);
    fi=cum_prob(i);
    li=ceil(-log2(p));
    binaryfrac='';
    value=fi;
    for b=1:li
        value=value*2;
        bit=floor(value);
        binaryfrac=strcat(binaryfrac,num2str(bit));
        value=value-bit;
    end
    codemap(symbols_sort{i})=binaryfrac;
end
for i=1:length(symbols_sort)
    fprintf('%s(p=%.4f):%s\n',symbols_sort{i},prob_sort(i),codemap(symbols_sort{i}));
end
testmsg='ABCDE';
encoded='';
for c=testmsg
    encoded=[encoded codemap(c)];
end
rev_map=containers.Map(values(codemap),keys(codemap));
for bit=encoded
    temp=[temp bit];
    if isKey(rev_map,temp)
        decoded=[decoded rev_map(temp)];
        temp='';
    end
end
end
