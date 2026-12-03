%%%%%%%%%%%%%% function adaptive step %%%%%%%%%%
% adapt_step
% MECE E4520 - Line Search algorithm
% CU - MECE - N.Chbat Oct2024
function etaopt = quadratic3pt_LS(X1,X2,X3,F1,F2,F3)
    a2 = ((F3 - F1)./(X3 - X1) - (F2 - F1)./(X2 - X1))./(X3 - X2);
    a1 = ((F2 - F1)./(X2 - X1)) - a2 .* (X1 + X2);
    % a0 = F1 - a1.*X1 - a2.*(X1.^2); % not important here
    %
    % Now, find X*: so, we'll set first derivative to 0 
    % dF/dX = a1 + 2*a2*X = 0
    % => X* = -a1/(2*a2)
    X_star = -0.5*(a1/a2);
    etaopt = X_star;
end % function