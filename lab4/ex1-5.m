trunks = 0;
r = 60;
while 1 
  if erlangb_iterative(r, trunks) < 0.01
    disp(['Number of required trunks: ' num2str(trunks) ' for r = ' num2str(r)]);
    break;
  endif
  trunks = trunks + 1;
endwhile