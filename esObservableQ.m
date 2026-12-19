function observableQ = esObservableQ(A,C)
observableQ = (rank(obsv(A,C))==length(A));
end