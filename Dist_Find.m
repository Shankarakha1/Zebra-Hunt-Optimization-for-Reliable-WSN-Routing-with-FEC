function Q= Dist_Find(P,V)

S=V;%% source node index
X=P(:,1);
Y=P(:,2);

D=length(P);
for s=1:length(V)
Pa=S(s);
X1=X;
Y1=Y;
X1(S)=[];
Y1(S)=[];

while(Pa(end)~=D)
    Ne=[];Dis=[];Re=[];
    for i=1:length(X1)
        if(X1(i)>X(Pa(end))&& X1(i)<X(D))
           if(Y1(i)>Y(Pa(end))&& Y1(i)<Y(D))
               Ne(end+1,:)=[X1(i) Y1(i)];
               Re(end+1)=i;
           end
        end
    end
    if(isempty(Re)~=1)
    S1=[X(Pa(end)) Y(Pa(end))];
    Dis=pdist2(Ne,S1);
    [v In]=sort(Dis);
    for j=1:length(X)
        if((Ne(In(1),1)==X(j)) && (Ne(In(1),2)==Y(j)))
            Pa(end+1)=j;
          break;
        end
    end
    X1(Re(In(1)))=[];
    Y1(Re(In(1)))=[];
    else
        Pa(end+1)=D;
    end
end
Q{s}=P(Pa,:);
end


