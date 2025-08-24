function [root,fx,ea,iter]=mynt(f,df,x0,es,maxit)
% Newton method: root location zeroes % [root, ea,iter]=mynt(f,df,x0,es, maxit) :
% uses Newton method to find the root of f
% input:
% f = name of function
% df= name of function derivative
% x0 = initial guess
% es = desired relative error (default = 0.0001%)
% maxit = maximum allowable iterations (default = 50)
% output:
% root = approximate root from the last iteration
% ea = absolute error (%)
% iter = number of iterations
if nargin<3, error('at least 3 input arguments required'), end
%test = func(x], varargin{:})*func(xu,varargin{:});
%if test›0,error('no sign change'), end 
if nargin<4 || isempty(es), es=1.0e-6; end 
if nargin<5|| isempty(maxit), maxit=50;end
iter = 0; xr = x0;
while (1)
    xrold = xr;
    xr=xrold-f(xrold)/df(xrold); %Newton method
    iter = iter + 1;
    if xr ~= 0, ea=abs(xr-xrold); end
    if ea <= es || iter >= maxit, break, end
end
root = xr; fx = f(xr);
