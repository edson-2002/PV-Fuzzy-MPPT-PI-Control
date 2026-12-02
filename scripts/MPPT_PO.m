
function D = MPPT_PO(V, I)
% MPPT Perturb and Observe
% Actualizacion cada 0.002 s

persistent Vprev Pprev Dprev

if isempty(Dprev)
    Dprev = 0.50;
    Vprev = V;
    Pprev = V*I;
end

P = V*I;

% Paso de perturbacion del duty
paso = 0.002;

dP = P - Pprev;
dV = V - Vprev;

D = Dprev;

% En un Boost, aumentar D suele reducir Vpv
if dP > 0
    if dV > 0
        D = Dprev - paso;
    elseif dV < 0
        D = Dprev + paso;
    end
elseif dP < 0
    if dV > 0
        D = Dprev + paso;
    elseif dV < 0
        D = Dprev - paso;
    end
end

% Limites iguales a los del Fuzzy incremental
D = min(max(D,0.25),0.75);

% Actualizar memoria
Dprev = D;
Vprev = V;
Pprev = P;
end

