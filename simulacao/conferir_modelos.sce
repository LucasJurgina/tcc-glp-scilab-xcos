// Conferencia das expressoes dos tres diagramas Xcos em SSP.
// Executar no Scilab. As colunas de tempo estao em segundos.
clear;
pasta = get_absolute_file_path("conferir_modelos.sce");
s = poly(0, "s");
numPlanta = 2.210;
denPlanta = 20.500*s^2 + 4.505*s + 1;
ganhosSSP = [2.91378, 0.70463, 1.86464;
             0.21853, 0.05285, 0.13985];
tempo = (0:0.01:100)';
saidas = zeros(length(tempo), 2);
for j = 1:2
    g = ganhosSSP(j, :);
    numMalha = numPlanta * (g(3)*s^2 + g(1)*s + g(2));
    denMalha = s*denPlanta + numMalha;
    sistema = syslin("c", numMalha/denMalha);
    saidas(:, j) = 85 * csim("step", tempo', sistema)';
end
csvWrite([tempo, saidas], pasta+"ssp_pid.csv", ",", ".", "%.10g");

// Degrau de -20 graus, atraso de 55 s e condicao inicial de 40 graus.
tTerm = (0:5:21600)';
tempoAtivo = max(tTerm - 55, zeros(tTerm));
temperatura = 20 + 20*exp(-tempoAtivo/6367);
csvWrite([tTerm, temperatura], pasta+"ssp_termico.csv", ",", ".", "%.10g");
