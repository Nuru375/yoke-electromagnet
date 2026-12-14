import numpy as np
import matplotlib.pyplot as plt
import scipy.sparse as sp
import scipy.sparse.linalg as spla

def long_sol(N,l,D,phi):
    # N: numero de espiras
    # l: largo del arrollamiento [m]
    # D: diametro de la seccion transversal del toro [m]
    # phi: diametro transversal del alambre [m]

    large = {}
    
    nespirasenl = np.floor(l/phi) # numero de espiras que caben en el largo l.
    L = 0 # largo total del alambre
    cnt = 1
    espac = 0
    for i in range(1, N+1):
        if cnt % 2 == 1: # capas impares
            if (i - espac) % nespirasenl == 0: # para que cuente desde 1 hasta nespirasenl
                L += 2 * np.pi * (D/2 + phi/2 + (cnt-1) * phi * np.sqrt(3)/2) # *espira
                espac += nespirasenl
                cnt += 1
            else:
                L += 2*np.pi*(D/2+phi/2+(cnt-1)*phi*np.sqrt(3)/2)

        else: # capas pares
            if (i - espac) % (nespirasenl - 1) == 0:
                L += 2*np.pi*(D/2+phi/2+(cnt-1)*phi*np.sqrt(3)/2) # *espira
                espac += nespirasenl - 1
                cnt += 1
            else:
                L += 2*np.pi*(D/2+phi/2+(cnt-1)*phi*np.sqrt(3)/2)

    if (N - espac) == 0:
        cnt -= 1

    large["L"] = L
    large["numberoflayer"] = cnt
    large["numberofturnsperl"] = nespirasenl
    large["numberofturnslastlayer"] = N - espac
    large["solenoideradius"] = D/2+phi+(cnt-1)*phi*np.sqrt(3)/2 # D/2+phi/2+(cnt-1)*phi

    return large

def resistence(elem,D,L,T,T0):
    match elem:
        case 'Cu':
            rho0 = 1.68e-8
            alpha = 0.004 # 0.0068 ?
        case _:
            print('Sorry. Only Cu element is accepted now!')
            return

    rho = rho0*(1 + alpha*(T-T0))
    return 4*rho*L/(np.pi*D**2)

#########################################
# MODIFICAR PARA INCORPORAR factor_centro
#########################################
def yoke_B(N,I,Ag,Ai,li,lg,ur):
    # ur: relative magnetic permeability: ui/u0
    # N: n° de vueltas
    # I: Dc current [A]
    # Ag: transversal area of the gap [same units as Ai]
    # Ai: transversal area of the yoke [same units as Ag]
    # li: linear dimension of the yoke [m]
    # lg: linear dimension of the gap [m]
    
    y = {}

    u0 = 4*np.pi*1e-7 # H/m
    if isinstance(ur, list): ur = np.array(ur)
    B_mT = u0*N*I / ((Ag/Ai)*li/ur + lg) * 1000 # mT
    
    y["ur"] = ur
    y["B_mT"] = B_mT
    # figure;
    # plot(ur,B);xlabel('relative magnetic permeability of metals');
    # ylabel('B [mT]');
    # title('YOKE');

    return y

def resolver_gap_laplace(d_nuc, d_min, lg, phi_grados, B_nominal_mT, biselado=False, graficar=True):
    """
    Resuelve la ecuacion de Laplace (nabla^2 Phi_M = 0) por diferencias finitas 2D
    en la region del entrehierro (corte longitudinal x-y).
    """
    u0 = 4 * np.pi * 1e-7  # Permeabilidad del vacio [H/m]
    B_nominal = B_nominal_mT * 1e-3  # Conversion de [mT] a [T]
    
    # Dominio fisico [m] y malla
    # Ventana:
    #   x: abarca el gap (lg) + un margen de los polos
    #   y: el doble del diametro del nucleo para capturar el campo disperso (fringing).
    Lx = 2.5 * lg
    Ly = 2.0 * d_nuc
    nx, ny = 800, 800
    
    dx = Lx / (nx - 1)
    dy = Ly / (ny - 1)
    x_vec = np.linspace(-Lx / 2, Lx / 2, nx)
    y_vec = np.linspace(-Ly / 2, Ly / 2, ny)
    
    # Diferencia de potencial magnetico entre polos: Delta_Phi_M = (B0 / u0) * lg
    Phi_polo = 0.5 * (B_nominal / u0) * lg
    
    # Geometria de los polos (Condiciones de borde de Dirichlet)
    Phi_M = np.zeros((ny, nx))
    frontera = np.zeros((ny, nx), dtype=bool)
    
    # Bordes exteriores de la caja de simulacion (Phi_M = 0 lejos del gap)
    frontera[0, :] = True
    frontera[ny - 1, :] = True
    frontera[:, 0] = True
    frontera[:, nx - 1] = True
    
    phi_rad = np.radians(phi_grados)
    r_nuc = d_nuc / 2.0
    
    # Construccion de los polos izquierdo (x <= -lg/2) y derecho (x >= +lg/2)
    for j in range(ny):
        for i in range(nx):
            x_pos = x_vec[i]
            y_pos = abs(y_vec[j])
            
            # Si 'biselado' es True, recortamos las esquinas del polo con el angulo phi del laser
            if biselado:
                # Radio maximo del polo permitido en la posicion x_pos segun el cono de angulo phi
                # r_limite = abs(x_pos) * np.tan(phi_rad)
                r_limite = max(d_min/2, abs(x_pos) * np.tan(phi_rad))
                radio_efectivo = min(r_nuc, r_limite)
            else:
                radio_efectivo = r_nuc
                
            # Polo izquierdo (+Phi_polo)
            if x_pos <= (-lg / 2.0) and y_pos <= radio_efectivo:
                Phi_M[j, i] = +Phi_polo
                frontera[j, i] = True
                
            # Polo derecho (-Phi_polo)
            elif x_pos >= (+lg / 2.0) and y_pos <= radio_efectivo:
                Phi_M[j, i] = -Phi_polo
                frontera[j, i] = True

    # Matriz para Diferencias Finitas
    num_nodos = nx * ny
    A = sp.lil_matrix((num_nodos, num_nodos))
    b = np.zeros(num_nodos)
    
    def indice(y, x):
        return y * nx + x

    # Diferencias centrales
    # Coeficientes para malla con pasos dx y dy posiblemente distintos:
    # (Phi_{x+1} - 2*Phi_x + Phi_{x-1})/dx^2 + (Phi_{y+1} - 2*Phi_y + Phi_{y-1})/dy^2 = 0
    inv_dx2 = 1.0 / (dx ** 2)
    inv_dy2 = 1.0 / (dy ** 2)
    peso_central = -2.0 * (inv_dx2 + inv_dy2)

    for y in range(ny):
        for x in range(nx):
            k = indice(y, x)
            
            if frontera[y, x] == True:
                A[k, k] = 1.0
                b[k] = Phi_M[y, x]
            else:
                A[k, k] = peso_central
                A[k, indice(y + 1, x)] = inv_dy2  # Vecino arriba
                A[k, indice(y - 1, x)] = inv_dy2  # Vecino abajo
                A[k, indice(y, x + 1)] = inv_dx2  # Vecino derecha
                A[k, indice(y, x - 1)] = inv_dx2  # Vecino izquierda
                b[k] = 0.0

    # Resolucion del sistema lineal
    Phi_plano = spla.spsolve(A.tocsc(), b)
    Phi_M = Phi_plano.reshape((ny, nx))
    
    # Calculo del campo magnetico B = -u0 * grad(Phi_M) en [mT]
    Hy, Hx = np.gradient(-Phi_M, dy, dx)
    Bx_mT = u0 * Hx * 1e3
    By_mT = u0 * Hy * 1e3
    B_mag_mT = np.hypot(Bx_mT, By_mT)
    
    # Máscara exclusiva para los polos metalicos (sin incluir los bordes de aire)
    polos_mask = np.zeros((ny, nx), dtype=bool)
    for j in range(ny):
        for i in range(nx):
            x_pos = x_vec[i]
            y_pos = abs(y_vec[j])
            r_ef = min(r_nuc, abs(x_pos) * np.tan(phi_rad)) if biselado else r_nuc
            if (x_pos <= -lg / 2.0 or x_pos >= +lg / 2.0) and (y_pos <= r_ef):
                polos_mask[j, i] = True

    # Enmascaramos el interior de los polos para que el plot solo muestre el aire
    B_plot_mT = np.ma.masked_where(polos_mask, B_mag_mT)
    
    # Extracción de metricas de diseño en el centro (x=0, y=0)
    idx_x0 = nx // 2
    idx_y0 = ny // 2
    B_centro_mT = B_mag_mT[idx_y0, idx_x0]
    
    # Diámetro efectivo numérico (integrando Bx en el plano central x=0)
    # Por simetria axial aproximada, A_g_num / A_i se relaciona con la integral del perfil
    flujo_lineal = np.trapezoid(Bx_mT[:, idx_x0], y_vec)
    d_efectivo_num = flujo_lineal / B_centro_mT
    Ag_num = np.pi * (d_efectivo_num / 2.0) ** 2

    if graficar:
        fig, ax = plt.subplots(figsize=(9, 6))
        X, Y = np.meshgrid(x_vec * 100, y_vec * 100)  # En [cm] para visualizacion
        
        # Limite superior del mapa de color ajustado al rango fisico del gap (~600-800 mT)
        vmax_plot = 1.25 * B_nominal_mT  # O fijar directamente: vmax_plot = 800.0
        niveles = np.linspace(0, vmax_plot, 45)
        
        mapa = ax.contourf(X, Y, B_plot_mT, levels=niveles, cmap='viridis')
        fig.colorbar(mapa, ax=ax, label='Magnitud de Campo Magnetico |B| [mT]')
        
        # Lineas de campo magnetico y contorno de los polos
        ax.streamplot(X, Y, Bx_mT, By_mT, color='white', linewidth=0.7, density=1.2)
        ax.contour(X, Y, frontera, levels=[0.5], colors='red', linewidths=2)
        
        # Haz laser a angulo phi
        y_laser = np.linspace(-Ly / 2, Ly / 2, 50) * 100
        x_laser = y_laser / np.tan(phi_rad)
        ax.plot(x_laser, y_laser, 'r--', linewidth=1.5, label=f'Eje Laser (phi={phi_grados}°)')
        
        ax.set_xlim(-Lx * 50, Lx * 50)
        ax.set_ylim(-Ly * 50, Ly * 50)
        ax.set_title('Distribucion de Campo Magnetico B en el Entrehierro (Laplace 2D)')
        ax.set_xlabel('Eje axial x [cm]')
        ax.set_ylabel('Eje transversal y [cm]')
        ax.legend(loc='upper right')
        plt.show()

    return {
        "B_centro_mT": B_centro_mT,
        "Ag_numerica_m2": Ag_num,
        "Bx_mT": Bx_mT,
        "By_mT": By_mT,
        "B_mT": B_mag_mT,
        "d_efectivo_num": d_efectivo_num,
        "d_efectivo_nucleo": radio_efectivo*2
    }

#### PRÓXIMAMENTE ####
# def electroiman_geometry(x1,y1,wx1,hy1,x2,y2,wx2,hy2,x3,y3,wx3,hy3,x4,y4,wx4,hy4,x5,y5,wx5,hy5,x6,y6,wx6,hy6,x7,y7,wx7,hy7,xbob1,ybob1,wbob1,hbob1,xbob2,ybob2,wbob2,hbob2):
#     figure;
#     rectangle('Position',[x1,y1,wx1,hy1],'Curvature',[0,0],'LineWidth',2,...
#         'LineStyle','-')
#     % Create the textarrow object: 
#     text(x1+wx1/2,y1+hy1/2,['l1= ' num2str(round(10*wx1)/10)],'FontSize',14);

#     rectangle('Position',[x2,y2,wx2,hy2],'Curvature',[0,0],'LineWidth',2,...
#         'LineStyle','-')
#     rectangle('Position',[x3,y3,wx3,hy3],'Curvature',[0,0],'LineWidth',2,...
#         'LineStyle','-')
#     % Create the textarrow object: 
#     text(x3+3*wx3/2,y3,['l2= ' num2str(round(10*hy3)/10)],'Rotation',90,'FontSize',14);
#     rectangle('Position',[x4,y4,wx4,hy4],'Curvature',[0,0],'LineWidth',2,...
#         'LineStyle','-')
#     rectangle('Position',[x5,y5,wx5,hy5],'Curvature',[0,0],'LineWidth',2,...
#         'LineStyle','-')

#     rectangle('Position',[x6,y6,wx6,hy6],'Curvature',[0,0],'LineWidth',2,...
#         'LineStyle','-')
#     rectangle('Position',[x7,y7,wx7,hy7],'Curvature',[0,0],'LineWidth',2,...
#         'LineStyle','-')
#     rectangle('Position',[xbob1,ybob1,wbob1,hbob1],'Curvature',[0,0],...
#         'FaceColor','r')
#     % Create the textarrow object: 
#     text(xbob1+wbob1/2,ybob1+hbob1,['l4= ' num2str(round(10*wbob1)/10)],'Rotation',0,'FontSize',14);
#     rectangle('Position',[xbob2,ybob2,wbob2,hbob2],'Curvature',[0,0],...
#         'FaceColor','r')
#     daspect([1,1,1])
#     xlabel('longitude [cm]');ylabel('longitude [cm]');grid on
#     axis square

