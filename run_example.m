clear; close all; figure('Color','w','Position',[100 100 900 420]);
subplot(1,2,1); c = moire_lattice('square',8); plot_lattice(c,0.2,0.2,3); title('square, R = 8');
subplot(1,2,2); h = moire_lattice('hex',8); plot_lattice(h,0.2,0.2,3); title('hexagonal, R = 8');
saveas(gcf,'example.png');
export_lattice(h,0.2,0.2,'hex_R8');     % writes hex_R8.csv, hex_R8.ctl, hex_R8.lsf
