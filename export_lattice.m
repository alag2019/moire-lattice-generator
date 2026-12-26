function export_lattice(c,r1,r2,base)
%EXPORT_LATTICE  Write a supercell to CSV, an MPB control file and a Lumerical script.
%   r1, r2 cylinder radii (units of a) of the two lattices; base output file name.
P = [ones(size(c.pos1,1),1) c.pos1 r1*ones(size(c.pos1,1),1); 2*ones(size(c.pos2,1),1) c.pos2 r2*ones(size(c.pos2,1),1)];
F = [c.f1; c.f2]*c.R;                            % coordinates along the unit basis vectors
f = fopen([base '.csv'],'w'); fprintf(f,'lattice,x,y,radius\n'); fprintf(f,'%d,%.10g,%.10g,%.10g\n',P'); fclose(f);
f = fopen([base '.ctl'],'w');
fprintf(f,'; merged %s lattice, R = %d. Run: mpb eps-cyl=12 eps-bg=1 %s.ctl\n',c.lattice,c.R,base);
fprintf(f,'(define-param eps-cyl 12)\n(define-param eps-bg 1)\n');
fprintf(f,'(set! geometry-lattice (make lattice (size %d %d no-size)\n  (basis1 %.12g %.12g) (basis2 %.12g %.12g)))\n',c.R,c.R,c.b');
fprintf(f,'(set! default-material (make dielectric (epsilon eps-bg)))\n(define cyl (make dielectric (epsilon eps-cyl)))\n(set! geometry (list\n');
fprintf(f,'  (make cylinder (material cyl) (center %.10g %.10g 0) (radius %.10g) (height infinity))\n',[F P(:,4)]');
fprintf(f,'))\n(define-param k-interp 4)\n(set! k-points (interpolate k-interp (list (vector3 0 0 0) (vector3 0.5 0 0) ');
if strcmp(c.lattice,'hex'), fprintf(f,'(vector3 (/ 3) (/ 3) 0)'); else, fprintf(f,'(vector3 0.5 0.5 0)'); end
fprintf(f,' (vector3 0 0 0))))\n(set-param! resolution 16)\n(set-param! num-bands %d)\n(run-tm)\n(run-te)\n',ceil(1.2*c.R^2)); fclose(f);
f = fopen([base '.lsf'],'w');
fprintf(f,'# merged %s lattice, R = %d (Lumerical FDTD). Set a, height and index first.\na = 500e-9; height = 220e-9; ncyl = 1.0;\n',c.lattice,c.R);
fprintf(f,'addcircle; set("x",%.10g*a); set("y",%.10g*a); set("z",0); set("radius",%.10g*a); set("z span",height); set("index",ncyl);\n',P(:,2:4)'); fclose(f);
end
