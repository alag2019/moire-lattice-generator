for L = {'square','hex'}
    for R = [2 5 9]
        c = moire_lattice(L{1},R);
        assert(size(c.pos1,1) == R^2 && size(c.pos2,1) == (R-1)^2,'site count');
        for q = 1:2                       % periodic nearest-neighbour distance = lattice period
            if q == 1, f = c.f1; a = 1; else, f = c.f2; a = R/(R-1); end
            d = f-f(1,:); [i,j] = ndgrid(-1:1); D = [];
            for s = [i(:) j(:)]', D = [D; vecnorm((d+s')*c.A,2,2)]; end %#ok<AGROW>
            assert(abs(min(D(D > 1e-6))-a) < 1e-9,'period %s %d',L{1},R);
        end
        assert(any(vecnorm(c.pos1,2,2) < 1e-9) && any(vecnorm(c.pos2,2,2) < 1e-9),'coincide at origin');
    end
end
c = moire_lattice('hex',5,[0.5 0.5]); b = tempname; export_lattice(c,0.2,0.3,b);
T = readmatrix([b '.csv']); s = fileread([b '.ctl']); l = fileread([b '.lsf']);
assert(size(T,1) == 41 && numel(strfind(s,'make cylinder')) == 41 && numel(strfind(l,'addcircle')) == 41,'export');
assert(sum(s == '(') == sum(s == ')'),'balanced parentheses');
assert(max(max(abs(T(1:25,2:3)-c.pos1))) < 1e-8,'positions'); delete([b '.*']);
disp('PASS moire-lattice-generator');
