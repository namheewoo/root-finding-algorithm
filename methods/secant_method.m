function [root,fx,ea, iter]=mysec(f,x0,x1, es, maxit)
% secant method: root location zeroes
% [root, ea, iter]=mysec(f, x0, x1, es, maxit) :
% uses secant method to find the root of f
% input:
% f = name of function
% x0,x1 = two initial guess
% es = desired relative error (default = 0.0001%)
% maxit = maximum allowable iterations (default = 50)
% output:
% root = approximate root from the last iteration
% ea - approximate relative error (%)
% iter = number of iterations
if nargin<3, error('at least 3 input arguments required'),end
if nargin<4 || isempty(es), es=1.0e-6;end
if nargin<5 || isempty(maxit), maxit=50;end
iter = 0; xrold1 = x0; xr=x1;
while (1)
    xrold = xrold1;
    xrold1 = xr;
    xr=xrold1-f(xrold)*(xrold2-xroldl) / (f(xrold2)-f(xroldl)); %secant method
    iter = iter + 1;
    if xr ~= 0,ea = abs(xr-xrold1) ;end
    if ea <= es || iter >= maxit, break, end
end
root = xr; fx = f(xr);