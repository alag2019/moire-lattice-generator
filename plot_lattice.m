function plot_lattice(c,r1,r2,tiles)
%PLOT_LATTICE  Draw tiles x tiles supercells; the dashed line is one supercell.
t = linspace(0,2*pi,25); n = (0:tiles-1)-(tiles-1)/2; hold on;
P = {c.pos1,c.pos2}; r = [r1 r2]; col = [0.1 0.3 0.8; 0.85 0.3 0.1];
for q = 1:2
    X = []; Y = [];
    for i = n, for j = n
        o = P{q}+[i j]*c.A; X = [X; o(:,1)+r(q)*cos(t)]; Y = [Y; o(:,2)+r(q)*sin(t)]; %#ok<AGROW>
    end, end
    patch(X',Y',col(q,:),'EdgeColor','none','FaceAlpha',0.6);
end
b = [-.5 -.5; .5 -.5; .5 .5; -.5 .5; -.5 -.5]*c.A; plot(b(:,1),b(:,2),'k--','LineWidth',1.2); axis equal off;
end
