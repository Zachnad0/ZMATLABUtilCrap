function freqPlot(filterFunc_w, freqRange_f, figNum, figTitle)
%freqPlot Plots gain and phase of given filter (with respect to syms 'w'), over a given frequency range.
arguments (Input)
    filterFunc_w (1,1) sym
    freqRange_f (1,2) double
    figNum (1,1) {isinteger}
    figTitle (1,1) string
end

    % Auto frequency unit scaling
    [~, maxFUnit, maxFExp] = engPrefix(freqRange_f(2));
    plotRange_f = freqRange_f .* 10^-maxFExp;

    % Transforming filter function
    syms w f real
    filterFunc_f = subs(filterFunc_w, w,  2*pi*f * 10^maxFExp);
    filterGain = 20*log10(abs(filterFunc_f));
    filterPhase = 180/pi * angle(filterFunc_f);

    % Rendering figure
    figure(figNum);
    yyaxis left
    fplot(filterGain, plotRange_f);
    ylabel("Gain (dB)");
    yyaxis right
    fplot(filterPhase, plotRange_f);
    ylabel("Phase (deg)");
    ylim([-180, 180]);

    % xscale log
    xlabel("Frequency (" + maxFUnit + "Hz)");
    % xlabel("asdasd");
    title(figTitle);
end