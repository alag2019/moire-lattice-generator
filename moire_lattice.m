function c = moire_lattice(lattice,R,shift)
%MOIRE_LATTICE  Supercell of a merged (moire) lattice made of two lattices with
%   periods a = 1 and a2 = R/(R-1), which coincide every R*a (R integer >= 2).
%   lattice 'square' or 'hex'; shift offset of lattice 2 in units of a2 along
%   the two basis vectors (default [0 0]: sites coincide at the origin;
%   [0.5 0.5] centres a site of one lattice on a void of the other).
%   c.pos1, c.pos2 site positions (R^2 and (R-1)^2 per supercell), c.A supercell
%   vectors (rows), c.b unit basis vectors, c.f1, c.f2 supercell-fractional sites
if nargin < 3, shift = [0 0]; end
assert(R >= 2 && R == round(R),'R must be an integer >= 2');
switch lower(lattice)
    case 'square', b = [1 0; 0 1];
    case 'hex',    b = [1 0; 1/2 sqrt(3)/2];
    otherwise, error('lattice must be square or hex');
end
[i,j] = ndgrid(0:R-1); f1 = [i(:) j(:)]/R;
[i,j] = ndgrid(0:R-2); f2 = mod(([i(:) j(:)]+shift)/(R-1),1);
wrap = @(f) mod(f+0.5+1e-12,1)-0.5-1e-12;
c = struct('lattice',lower(lattice),'R',R,'A',R*b,'b',b,'f1',wrap(f1),'f2',wrap(f2));
c.pos1 = c.f1*c.A; c.pos2 = c.f2*c.A;
end
