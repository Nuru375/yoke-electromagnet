import numpy as np
import electroiman.aux_func as aux
import time
import json

def to_json(obj):
    if isinstance(obj, dict):
        return {str(k): to_json(v) for k, v in obj.items()}
    elif isinstance(obj, list):
        return [to_json(v) for v in obj]
    elif isinstance(obj, np.ndarray):
        return obj.tolist()
    elif isinstance(obj, np.integer):
        return int(obj)
    elif isinstance(obj, np.floating):
        return float(obj)
    elif isinstance(obj, np.bool_):
        return bool(obj)
    return obj

def resolver_gap(N,I,l,d_nuc,li,lg,ur,phi,Ag,Ai,outputs):
    if not li:
        li = 3*d_nuc+2*l-lg+4*outputs["bobinado"]["radioconbobinado_m"]/np.tan(phi*np.pi/180)+2*outputs["bobinado"]["radioconbobinado_m"]
        y = aux.yoke_B(N,I,Ag,Ai,li,lg,ur)
        radiotransvgap_m = np.sqrt(Ag/np.pi)
        largototalminimo_m = li
        wx1 = 2*d_nuc+l+2*outputs["bobinado"]["radioconbobinado_m"]/np.tan(phi*np.pi/180)
        largo_l1_m = wx1
        hy2 = outputs["bobinado"]["radioconbobinado_m"] - d_nuc/2
        largo_l2_m = hy2
        # wx4=d_nuc+l/2
        wx6=outputs["bobinado"]["radioconbobinado_m"]/np.tan(phi*np.pi/180)-lg/2
        largo_l4_m = wx6
        B_mT = y["B_mT"]
        # Dibuja la geometria del electroiman
        # electroiman_geometry(0,0,wx1*100,d_nuc*100,0,d_nuc*100,d_nuc*100,hy2*100,wx1*100-d_nuc*100,d_nuc*100,d_nuc*100,hy2*100,0,d_nuc*100+hy2*100,wx4*100,d_nuc*100,wx1*100-d_nuc*100-l*100/2,d_nuc*100+hy2*100,wx4*100,d_nuc*100,d_nuc*100+l*100/2,d_nuc*100+hy2*100,wx6*100,d_nuc*100,wx1*100-d_nuc*100-l*100/2-wx6*100,d_nuc*100+hy2*100,wx6*100,d_nuc*100,d_nuc*100,d_nuc*100+hy2*100+d_nuc*100/2-ele.outputs.bobinado.radioconbobinado_m*100,l*100/2,2*ele.outputs.bobinado.radioconbobinado_m*100,wx1*100-d_nuc*100-l*100/2,d_nuc*100+hy2*100+d_nuc*100/2-ele.outputs.bobinado.radioconbobinado_m*100,l*100/2,2*ele.outputs.bobinado.radioconbobinado_m*100)
        return {
            "B_mT": B_mT,
            "nucleo": {
                "radiotransvgap_m": radiotransvgap_m,
                "largototalminimo_m": largototalminimo_m,
                "largo_l1_m": largo_l1_m,
                "largo_l2_m": largo_l2_m,
                "largo_l4_m": largo_l4_m
            },
            'li': li
        }
    elif l>li:
        print('El largo del bobinado debe ser a lo mas el largo del yoke')
        return
    else:
        y = aux.yoke_B(N,I,Ag,Ai,li,lg,ur)
        largototal_m = li
        B_mT = y["B_mT"]
        return {
            "B_mT": B_mT,
            "largototal_m": largototal_m
        }

def electroiman(elem,D,N,T0,I,l,d_nuc,d_min,emisividad,hconv,porAg,li,lg,ur,phi,biselado=True):
    # Calcula campo magnético en entrehierro de electroimán en forma de yoke.
    # 
    # electroiman(elem,D,N,T0,I,l,d_nuc,emisividad,hconv,porAg,li,lg,ur,phi)
    #
    # elem: elemento quimico del alambre del bobinado. Ej: 'Cu' (¡solo este elemento!).
    # D: diametro alambre [m].
    # N: numero de vueltas del solenoide.
    # T0: temperatura ambiente [°C]
    # I: corriente suministrada por la fuente al bobinado [A].
    # l: largo del bobinado [m].
    # d_nuc: diametro del nucleo (sección cilíndrica) [m].
    # emisividad: 0<emisividad<1; para cuerpo negro = 1
    # hconv: factor de conveccion del bobinado en aire ~10-100 es lo normal.
    # porAg: area transversal del flujo en el gap (entrehierro).
    # Si porAg=''---> tiene en cuenta el angulo de incidencia del laser,
    #               el cual reduce la sección transversal del núcleo.
    #               Considera que todas las líneas de B atraviesan esta región.
    #        ='corrlgphi'----> tiene en cuenta el angulo de incidencia del laser,
    #                      el cual reduce la sección transversal del núcleo.
    #                      Además corrige por largo de gap no despreciable.
    #                      M. A. Plonus, Electromagnetismo aplicado.
    #        ='corrlg'---->corrige por largo de gap no despreciable.
    #                      M. A. Plonus, Electromagnetismo aplicado.
    #        =algun valor. No corta por incidencia del laser ni corrige por
    #        largo del gap.
    # li: largo total del yoke. Si li='', significa que tira la longitud mínima
    # del yoke [m].
    # lg: largo del gap [m].
    # ur: permeabilidad magnetica del yoke.
    # phi: ángulo de incidencia del laser respecto al eje central del nucleo [°].
    # 
    # Ejemplo de uso:
    # yoke=electroiman('Cu',1.2e-3,1000,25,10,2*8e-2,2e-2,0.5,500,'corr','',
    #                                              1e-2,[3 10 100 500 1000],40)
    #
    # Funciones que usa: yoke_B.m, long_sol.m, resistence.m y electroiman_geometry.m
    #
    # Autores: Dr. Claudio J Bonin y Dr. Fernando Bonetto

    inputs = {"bobinado": {}, "nucleo": {}, "entrehierro": {}}
    outputs = {"bobinado": {}, "nucleo": {}}

    #### Caracteristicas fisicas del alambre ####
    match elem:
        case 'Cu':
            rho0 = 1.68e-8 # 1.68 @ 20°C
            alpha = 0.004 # coeficiente térmico del Cu.

            inputs["bobinado"]["elemento"] = 'Cu'
            inputs["bobinado"]["resistividada20C_Ohmxm"] = rho0
            inputs["bobinado"]["coeficientetermico"] = alpha            
            inputs["bobinado"]["densidad_kgxm3"] = 8.96e3
            inputs["bobinado"]["coeficientedillineal"] = 1.76e-5
        case _:
            print('Sorry. Only Cu element is accepted now!')
            return inputs, outputs

    inputs["Tambiente_C"] = T0
    inputs["bobinado"]["diametrosecciondelalambre_m"] = D
    inputs["bobinado"]["numerodevueltas"] = N
    inputs["bobinado"]["corriente_A"] = I
    inputs["bobinado"]["largodelbobinado_m"] = l
    inputs["nucleo"]["diametroseccioncilindrica_m"] = d_nuc
    inputs["nucleo"]["largototal_m"] = li
    inputs["nucleo"]["permeabilidadmagrelativa"] = ur
    inputs["emisividad"] = emisividad
    inputs["factordeconveccion"] = hconv
    inputs["entrehierro"]["secciontransversal_porcentajedeAi"] = porAg
    inputs["entrehierro"]["largodelentrehierro_m"] = lg
    inputs["anguloincidencialaser_grados"] = phi

    ##### Pasa temperatura en grados Celsius a temperatura absoluta ####
    T0 += 273.15 # Kelvin

    ##########################################################################
    # Calcula largo total del alambre "L"; numero de capas de espiras y radio
    # total del bobinado (sumando el nucleo).
    ##########################################################################
    longsol = aux.long_sol(N,l,d_nuc,D)
    L = longsol["L"]
    R_ext = longsol["solenoideradius"]
    R_int = d_nuc / 2.0
    A_extbob = 2*np.pi*R_ext*l
    
    # Área de las "tapas" que aparecen por el espesor del bobinado
    num_carretes = 2
    A_tapas = num_carretes * 2*np.pi*(R_ext**2 - R_int**2)
    
    # Área equivalente de disipación por conducción hacia el núcleo de hierro (efecto aleta)
    k_hierro = 60.0  # Conductividad térmica típica del hierro/acero dulce [W/(m*K)]
    L_aleta = np.sqrt((k_hierro * d_nuc) / (4.0 * hconv))  # Longitud térmica activa en el núcleo
    A_nucleo_ef = num_carretes * 2 * (np.pi * d_nuc * L_aleta)
    
    # Área total efectiva de disipación térmica
    A = A_extbob + 0.7 * A_tapas + A_nucleo_ef
    
    outputs["bobinado"]["areaefectivadisipacion_m2"] = A
    outputs["bobinado"]["largodelalambre_m"] = L
    outputs["bobinado"]["radioconbobinado_m"] = R_ext
    outputs["bobinado"]["numerocapasespiras"] = longsol["numberoflayer"]
    outputs["bobinado"]["numeroespirasporl"] = longsol["numberofturnsperl"]
    outputs["bobinado"]["numeroespirasultimacapa"] = longsol["numberofturnslastlayer"]
    outputs["bobinado"]["pesoalambre_kg"] = (
        inputs["bobinado"]["densidad_kgxm3"] * np.pi * D**2 / 4 * L
    )

    #### Cálculo del campo magnetico B [mT] del toro en el gap ####
    Ai = (np.pi * d_nuc**2) / 4
    if porAg == 'laplace':
        res_lap = aux.resolver_gap_laplace(
            d_nuc=d_nuc, d_min=d_min, lg=lg, phi_grados=phi, 
            B_nominal_mT=1.0, biselado=biselado, graficar=True
        )
        Ag = res_lap["Ag_numerica_m2"]
        factor_centro = res_lap["B_centro_mT"]
        outputs["nucleo"]["secciontransversal"] = ('Laplace 2D', (Ag/Ai)*100)
        outputs["nucleo"]["d_efectivo_nucleo_cm"] = res_lap["d_efectivo_nucleo"]*1e2
        outputs["nucleo"]["d_efectivo_num_cm"] = res_lap["d_efectivo_num"]*1e2
    else:
        match porAg:
            case '':
                # tiene en cuenta el angulo de incidencia del laser, el cual reduce la sección transversal del núcleo.
                # Considera que todas las líneas de B atraviesan esta región.
                Ag = np.pi*(lg * np.tan(phi * np.pi/180) / 2)**2
                outputs["nucleo"]["secciontransversal"] = ('Ag = pi*(lg*tan(phi*pi/180)/2)^2', (Ag/Ai)*100)
            case 'corrlgphi':
                # tiene en cuenta el angulo de incidencia del laser, el cual reduce la sección transversal del núcleo.
                # Además corrige por largo de gap no despreciable.
                Ag = np.pi/4*(lg*np.tan(phi*np.pi/180)+lg)**2 # correccion M. A. Plonus.
                outputs["nucleo"]["secciontransversal"] = ('Ag = pi/4*(lg*tan(phi*pi/180)+lg)^2', (Ag/Ai)*100)
            case 'corrlg':
                # Solo corrige por largo de gap no despreciable.
                Ag = np.pi/4*(d_nuc+lg)**2 # correccion M. A. Plonus.
                outputs["nucleo"]["secciontransversal"] = ('Ag = pi/4*(d_nuc+lg)^2', (Ag/Ai)*100)
            case _:
                Ag = Ai*porAg/100
                outputs["nucleo"]["secciontransversal"] = ('Ag = Ai*porAg/100', (Ag/Ai)*100)
        factor_centro = 1.0
        
    res_geo = resolver_gap(N,I,l,d_nuc,li,lg,ur,phi,Ag,Ai,outputs)
    if not li: outputs["nucleo"].update(res_geo["nucleo"])
    elif l>li: return inputs, outputs
    else: outputs["largototal_m"] = res_geo["largototal_m"]
    outputs["B_mT"] = res_geo["B_mT"] * factor_centro
    
    ##########################################################################
    # Cálculo de la Temperatura del bobinado asumiendo estado de equilibrio térmico
    ##########################################################################
    sigma = 5.67e-8 # W/m^2 - K^4
    R_ref_20C = 4 * rho0 * L / (np.pi * D**2)
    p = [
        emisividad*sigma,
        0,
        0,
        hconv - (I**2 * R_ref_20C * alpha) / A,
        -hconv * T0 + (I**2 * R_ref_20C / A) * (-1 + alpha * 293.15) - emisividad * sigma * T0**4
    ]
    Taux = np.roots(p) # Calcula raices del polinomio de grado 4 en T
    Taux2 = Taux[np.isreal(Taux)].real
    T = Taux2[Taux2 >= T0]

    if T.size == 0:
        T = float(T0)
        outputs["message"] = '¡T=T0!'
    else:
        T = float(T[0])
    outputs["bobinado"]["temperatura_C"] = T - 273.15
    
    ##########################################################################
    # Calcula la resistencia del bobinado "R" según temperatura del mismo.
    ##########################################################################
    R = aux.resistence(elem,D,L,T,293.15)
    outputs["bobinado"]["resistenciasolenoide_ohm"] = R
    R0 = aux.resistence(elem,D,L,T0,293.15) # T0 ya está en Kelvin
    inputs["bobinado"]["resistenciasolenoideaT0_ohm"] = R0
    
    f = 1 # Hz
    u0 = 4*np.pi*1e-7
    ur = np.array(ur) if np.size(ur) > 1 else np.float16(ur)
    if not li: li = res_geo["li"]
    L_ind = (N**2 * u0 * Ag) / (lg + (Ag/Ai) * ur/li)
    X_L = 2 * np.pi * f * L_ind
    
    Z = np.sqrt(R**2 + X_L**2)
    
    ##########################################################################
    # Calcula la potencia disipada en el bobinado "R" según temperatura del mismo.
    ##########################################################################
    I_rms_sqr = I**2 / 2 # (I / sqrt(2))^2
    S = I_rms_sqr * Z # Potencia aparente: es lo que exige la fuente
    P_elec = I_rms_sqr * R # + P_nucleo, Potencia activa: es la que se convierte en calor
    outputs["bobinado"]["potenciaelectrica_W"] = P_elec
    outputs["bobinado"]["potenciaaparente_W"] = S

    return inputs, outputs

def optimizar_electroiman(T_max_C=120.0, P_max_W=500.0, **args):
    mejor_B = 0.0
    mejor_config = None
    i = 0
    
    # Bucle externo: Geometria de los polos
    for d_nuc in args['d_nuc_values']: # Diametro de nucleo: 1.5 a 4.0 cm
        for biselado in [False, True]: # Polos cilindricos vs troncoconicos
            Ai = (np.pi * d_nuc**2) / 4.0
            
            # Ejecución del módulo con diferencias finitas
            t0 = time.time()
            res_lap = aux.resolver_gap_laplace(
                d_nuc, args['d_min'], args['lg'], args['phi'], B_nominal_mT=1.0, 
                biselado=biselado, graficar=False
            )
            t = time.time()
            Ag_num = res_lap["Ag_numerica_m2"]
            f_centro = res_lap["B_centro_mT"]
            
            # Bucle interno: Parámetros del bobinado
            for D in args['D_values']: # Diametro de alambre Cu [m]
                for l in args['l_values']: # Largo del carrete [m]
                    for N in args['N_values']: # Numero de espiras
                        for ur in args['ur']: # Permeabilidad magnética
                            
                            args_nuevos = {
                                'elem': args['elem'],
                                'D': D,
                                'N': N,
                                'T0': args['T0'],
                                'I': args['I'],
                                'l': l,
                                'd_nuc': d_nuc,
                                'd_min': args['d_min'],
                                'emisividad': args['emisividad'],
                                'hconv': args['hconv'],
                                'porAg': (Ag_num/Ai)*100,
                                'li': '',
                                'lg': args['lg'],
                                'ur': ur,
                                'phi': args['phi'],
                            }
                            _, out = electroiman(**args_nuevos)
                            
                            T_bob = out["bobinado"]["temperatura_C"]
                            P_bob = out["bobinado"]["potenciaelectrica_W"]
                            B_real = out["B_mT"] * f_centro
                            
                            # Verificar restricciones térmicas y de fuente
                            if (T_bob <= T_max_C and P_bob <= P_max_W
                                and B_real > mejor_B):
                                    mejor_B = B_real
                                    mejor_config = {
                                        "B_centro_mT": B_real,
                                        "d_nuc_cm": d_nuc * 100,
                                        "biselado": biselado,
                                        "D_mm": D * 1e3,
                                        "l_cm": l * 100,
                                        "N": N,
                                        "I_A": args['I'],
                                        "T_C": T_bob,
                                        "Pot_W": P_bob,
                                        "li_min_m": out["nucleo"]["largototalminimo_m"]
                                    }
            print("Duración del módulo de diferencias finitas:")
            print(f"t = {t-t0:.1f} [seg]")
    return mejor_config

if __name__ == "__main__":
    # config_inicial = {
    #     'elem': 'Cu',
    #     'D_values': [1.0e-3, 1.2e-3, 1.5e-3],
    #     'N_values': np.arange(1000, 3000, 500),
    #     'T0': 25,
    #     'I': 10,
    #     'l': 7.6e-2,
    #     'l_values': np.linspace(5e-2, 12e-2, 5),
    #     'd_nuc_values': np.linspace(1.5e-2, 4.0e-2, 6),
    #     'd_min': 5e-3,
    #     'emisividad': 0.8,
    #     'hconv': 10,
    #     'lg': 1.115e-2,
    #     'ur': [1000],
    #     'phi': 40
    # }
    # mejor_config = optimizar_electroiman(
    #     T_max_C=120.0, P_max_W=250.0, **config_inicial)
    
    # mejor_config = to_json(mejor_config)
    # with open("configs.json", "a", encoding="utf-8") as f:
    #     json.dump(mejor_config, f, indent=4, ensure_ascii=False)
    
    
    def get_config(config = None, file = 0) -> dict:
        with open('configs.json', 'r', encoding='utf-8') as f:
            CONFIGS = json.load(f)
        CONFIG_BASE = CONFIGS["reales"]["1"]
        
        if not file: 
            if not config:
                return CONFIG_BASE
            args = config
        else:
            args = CONFIGS["optimos"][str(file)]
            
        CONFIG = CONFIG_BASE.copy()
        CONFIG.update({
            'I': 5, 'ur': [1000, 2000, 3000],
            'd_nuc': args['d_nuc_cm']*1e-2, 'D': args['D_mm']*1e-3, 
            'l': args['l_cm']*1e-2, 'li': args['li_min_m'], 'N': args['N']
        })
        return CONFIG
    
    inp, outp = electroiman(**get_config(file=4))
    