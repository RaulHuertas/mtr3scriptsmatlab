function controlableQ = esControlableQ(A,B)
controlableQ = (rank(ctrb(A,B))==length(A));
end
