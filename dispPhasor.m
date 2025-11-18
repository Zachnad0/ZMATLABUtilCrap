function dispPhasor(complexNum)
   format shortG;
   disp(abs(complexNum) + " ∠ " + 180/pi * (angle(complexNum)) + "°");
   format default
end