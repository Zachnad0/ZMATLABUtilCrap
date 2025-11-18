function z = paraZ(args)
%PARAZ Symbolic or numeric parallel impedance operation.
arguments (Input)
    args (1,:)
end

arguments (Output)
    z (1,1)
end
    z = simplify( 1 / sum(1 ./ args) );
end