function value = kilohinta (price, grams)
  ## -*- texinfo -*-
  ## @deftypefn {} {@var{value} =} kilohinta (@var{price}, @var{grams})
  ## Price per kilo in EUR/kg: @code{price * 1000 / grams}.
  ##
  ## Compare grocery and coffee offers by kilohinta instead of pack
  ## price, so different pack sizes rank fairly.  Inputs may be scalars
  ## or same-sized arrays (scalar expansion applies); every price must
  ## be finite and >= 0 and every weight finite and > 0.
  ##
  ## Example:
  ## @example
  ## kilohinta (5.49, 450)   % 12.20 EUR/kg
  ## kilohinta (6.00, 500)   % 12.00 EUR/kg, cheaper per kilo
  ## @end example
  ## @seealso{kilohinta_compare}
  ## @end deftypefn

  if (nargin != 2)
    error ("kilohinta:invalidInput", "kilohinta expects price and grams");
  endif
  if (! isnumeric (price) || ! isreal (price) || any (! isfinite (price(:))))
    error ("kilohinta:invalidPrice", "price must be finite and numeric");
  endif
  if (! isnumeric (grams) || ! isreal (grams) || any (! isfinite (grams(:))))
    error ("kilohinta:invalidGrams", "grams must be finite and numeric");
  endif
  if (any (price(:) < 0))
    error ("kilohinta:invalidPrice", "price must not be negative");
  endif
  if (any (grams(:) <= 0))
    error ("kilohinta:invalidGrams", "weight in grams must be positive");
  endif

  value = price .* 1000 ./ grams;
endfunction

%!test
%! assert (kilohinta (6.00, 500), 12.00, 1e-9);
%! assert (kilohinta (5.49, 450), 12.20, 1e-9);
%! assert (kilohinta ([6.00, 5.49], [500, 450]), [12.00, 12.20], 1e-9);
%! assert (kilohinta (0, 500), 0, 1e-9);

%!error kilohinta (-1, 500)
%!error kilohinta (5.49, 0)
%!error kilohinta (5.49, -450)
