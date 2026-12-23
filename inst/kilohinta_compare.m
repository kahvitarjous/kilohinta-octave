function [eur_per_kg, order] = kilohinta_compare (prices, grams)
  ## -*- texinfo -*-
  ## @deftypefn {} {[@var{eur_per_kg}, @var{order}] =} kilohinta_compare (@var{prices}, @var{grams})
  ## Rank offers cheapest per kilo first.
  ##
  ## @var{prices} and @var{grams} are equal-length vectors of pack
  ## prices (EUR) and weights (g).  Returns the EUR/kg values sorted
  ## ascending and the indices of the offers in that order.
  ##
  ## Example:
  ## @example
  ## [eurkg, order] = kilohinta_compare ([5.49, 6.00], [450, 500])
  ## % eurkg = [12.00, 12.20], order = [2, 1]
  ## @end example
  ## @seealso{kilohinta}
  ## @end deftypefn

  if (nargin != 2 || numel (prices) != numel (grams) || isempty (prices))
    error ("kilohinta:invalidInput", ...
           "prices and grams must be non-empty and equally long");
  endif

  values = kilohinta (prices(:).', grams(:).');
  [eur_per_kg, order] = sort (values);
endfunction

%!test
%! [eurkg, order] = kilohinta_compare ([5.49, 6.00], [450, 500]);
%! assert (eurkg, [12.00, 12.20], 1e-9);
%! assert (order, [2, 1]);

%!error kilohinta_compare ([5.49], [450, 500])
%!error kilohinta_compare ([-1], [500])
