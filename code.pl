
%figurita/3 (Número, Tipo (Personajes)). 
%   Ej: figurita(1, esBasica([myMelody, kitty]))

%figurita/2(Numero, Tipo). 
%Ej: figurita(7, esRompecabezas(restaurante)).

%esBasica(). 
%esBrillante().
%esRompecabezas().

%coleccionista(Nombre, ListaDeFiguritas, MétodoDeAdquisición).
%paquete(NumeroDePaquete).
%donador(Nombre). 

%Andy consiguió las figuritas 2 y 4 en su primer paquete, la 7 y la 6 en el segundo, y la 8, 1, 3 y 5 en el tercero.
coleccionista(andy, [2, 4], paquete(1)).
coleccionista(andy, [7, 6], paquete(2)).
coleccionista(andy, [8, 1, 3, 5], paquete(3)).

%Flor consiguió la 5 tanto en su primer como en su segundo paquete.
coleccionista(flor, [5], paquete(1)).
coleccionista(flor, [5], paquete(2)).

%Flor consiguió las figuritas 4 y 7 porque se las dio Andy
coleccionista(flor, [4, 7], donador(andy)).

%Andy, a la figurita 1 la recibió de Flor. 
coleccionista(andy, [1], donador(flor)).

%Bobby le dio a Flor la figurita 2 y Flor le dio a Bobby las figuritas 1, 4, y 6.
coleccionista(bobby, [1,4,6], donador(flor)).
coleccionista(flor, [2], donador(bobby)).

%Bobby por otro lado consiguió las figuritas 3 y 5 en su primer paquete y la 7 en el segundo.
coleccionista(bobby, [3,5], paquete(1)).
coleccionista(bobby, [7], paquete(2)).

%Lala sólo abrió un paquete que tenía las figuritas 3, 7 y 1.
coleccionista(lala, [3,7,1], paquete(1)).

%Pablito recibió de Lala la 1
coleccionista(pablito, [1], donador(lala)).

%Pablito le dio a Lala la 5.
coleccionista(lala, [5], donador(pablito)).

%Toto tiene la 1 porque le vino en su primer paquete.
coleccionista(toto, [1], paquete(1)).

%Toto le dio la 2 a Pablito.
coleccionista(pablito, [2], donador(toto)).

%Toto recibió de Pablito la 6.
coleccionista(toto, [6], donador(pablito)).

%Juanchi no tiene ninguna figurita.
%La figurita 9 no la tiene nadie.

% 1) Saber qué figuritas tiene una persona. 
%si fue recibida de otra persona o la consiguió sacándola de un paquete.  

queFiguritasTiene(Nombre, Figuritas):-
    coleccionista(Nombre, _,_),
    findall(Figurita, tieneFigurita(Nombre, Figurita, _), Figuritas).

%tieneFigurita(Nombre, Figurita, Paquete):-
    %coleccionista(Nombre, Paquete, _),
    %member(Figurita, Paquete).

%correccion:
tieneFigurita(Nombre, Figurita, paquete(Paquete)):-
    coleccionista(Nombre, Figuritas, paquete(Paquete)),
    member(Figurita, Figuritas).

tieneFigurita(Nombre, Figurita, donador(Donador)):-
    coleccionista(Nombre, Figuritas, donador(Donador)),
    member(Figurita, Figuritas).


cuantasFiguritasTiene(Nombre, Cuantas):-
    figuritasRecibidas(Nombre, Figuritas1),
    figuritasObtenidas(Nombre, Figuritas2),
    Cuantas is Figuritas1 + Figuritas2.

figuritasRecibidas(Nombre, Cantidad):-
    coleccionista(Nombre, _, _),
    findall( Figuritas , coleccionista(Nombre, Figuritas, donador(_)), FiguritasRecibidas),
    length(FiguritasRecibidas, Cantidad).

figuritasObtenidas(Nombre, Cantidad):-
    coleccionista(Nombre, _, _),
    findall( Figuritas , coleccionista(Nombre, Figuritas, paquete(_)), FiguritasObtenidad),
    length(FiguritasObtenidas, Cantidad).



% 2) Relacionar a una persona con una figurita si la tiene repetida, 
%que se cumple cuando consiguió la figurita en cuestión más de una vez.

tieneRepetida(Nombre, Figurita) :-
    tieneFigurita(Nombre, Figurita, FormaDeObtencion),
    tieneFigurita(Nombre, Figurita, FormaDeObtencion2),
    FormaDeObtencion \= FormaDeObtencion2. 


% 3) Saber si una figurita es rara, que se cumple ante alguna de estas condiciones:
% nadie la consiguió en los primeros 2 paquetes que abrió,

esRara(Figurita):-
    tieneFigurita(_, Figurita, _),
    not(laConsiguioRapido(Figurita)).

laConsiguioRapido(Figurita):-
    tieneFigurita(Nombre, Figurita, _),
    coleccionista(Nombre, Figuritas, paquete(NumeroDePaquete)),
    member(Figurita, Figuritas),
    NumeroDePaquete =< 2.

% menos de la mitad de las personas que coleccionan las figuritas la consiguieron, y nadie la tiene repetida.
esRara(Figurita):-
    totalColeccionistas(Total),
    cantidadConFigurita(Figurita, Cuantos),
    Mitad is Total/2,
    Cuantos < Mitad,
    not(tieneRepetida(_, Figurita)).

% findall se reemplaza por setof cuando no queres q se repitan elementos de la lista
totalColeccionistas(Total) :-
    setof(Nombre, coleccionista(Nombre, _, _), ListaColeccionistas),
    length(ListaColeccionistas, Total).

cantidadConFigurita(Figurita, Cuantos):- %se podria/ tendria q poner setof en vez de findall
    setof(Nombre, coleccionistasConFigurita(Nombre, Paquete, Figurita), ListaDeColeccionistasDeFigurita),
    length(ListaDeColeccionistasDeFigurita, Cuantos).

coleccionistasConFigurita(Nombre, Paquete, Figurita):-
    (coleccionista(Nombre, Paquete, _), 
    member(Figurita, Paquete)).


%figurita/2 (Número, Tipo([Personajes])). 
%   Ej: figurita(1, esBasica([myMelody, kitty]))

%figurita/2(Numero, Tipo). 
%   Ej: figurita(7, esRompecabezas(restaurante)).

% La 1 es una figurita básica que incluye a los personajes kitty y keroppi.
figurita(1, esBasica([kitty, keroppi])).

% La 2 es una figurita brillante y aparece kitty. 
figurita(2, esBrillante(kitty)).

% La 3 es una figurita brillante y aparece myMelody.
figurita(3, esBrillante(myMelody)).

% La 4 es una figurita básica que no incluye a ningún personaje.
figurita(4, esBasica).

% Hay 3 figuritas que conforman un rompecabezas de un restaurante: son la 5, la 6 y la 7.
figurita(5, esRompecabezas(restaurante)).
figurita(6, esRompecabezas(restaurante)).
figurita(7, esRompecabezas(restaurante)).

% La 8 es una figurita básica que incluye a todos los personajes de la franquicia.
figurita(8, esBasica([kitty, cinnamoroll, badtzMaru, keroppi, pompompurin, gudetama, myMelody, littleTwinStars, kuromi ])).

% Popularidades de los personajes: popularidad(Personaje, Popularidad).
popularidad(kitty, 5).
popularidad(cinnamoroll, 4).
popularidad(badtzMaru, 2).
popularidad(keroppi, 3).
popularidad(pompompurin, 4). 
popularidad(gudetama, 1).
popularidad(myMelody, 3).
popularidad(littleTwinStars, 2).
popularidad(kuromi, 5).

% 5) saber si una figurita es valiosa, que se cumple si es rara o si el nivel de atractivo de su imagen es mayor a 7. 

esValiosa(NumeroDeFigurita):-
    tieneFigurita(_, NumeroDeFigurita, _),
    esRara(NumeroDeFigurita).

esValiosa(NumeroDeFigurita):-
    tieneFigurita(_, NumeroDeFigurita, _),
    nivelDeAtractivo(NumeroDeFigurita, NivelDeAtractivo),
    NivelDeAtractivo > 7.

nivelDeAtractivo(NumeroDeFigurita, Nivel):-
    figurita(NumeroDeFigurita, Tipo),
    nivelDeAtractivoPorTipo(NumeroDeFigurita, Tipo, Atractivo).

% Si se trata de una imagen brillante, su atractivo es 5 multiplicado por la popularidad del personaje de la imagen,
nivelDeAtractivoPorTipo(NumeroDeFigurita, esBrillante(Personaje), Atractivo):-
    popularidad(Personaje, Popularidad),
    Atractivo is 5 * Popularidad.

% mientras que para las básicas es la suma de la popularidad de cada personaje que aparezca.
nivelDeAtractivoPorTipo(NumeroDeFigurita, esBasica(Personajes), Atractivo):-
    findall(Popularidad, popularidadDelPersonaje(Personajes, Popularidad), ListaDePopularidades),
    sumlist(ListaDePopularidad, Atractivo).

popularidadDelPersonaje(Personajes, Popularidad):-
    member(Personaje, Personajes),
    popularidad(Personaje, Popularidad).

% Si se trata de una parte de un rompecabezas, el atractivo es 2 si el rompecabezas tiene hasta 2 partes; 
nivelDeAtractivoPorTipo(NumeroDeFigurita, esRompecabezas(Imagen), 2):-
    figurita(NumeroDeFigurita, esRompecabezas(Imagen)),
    figurita(OtroNumero, esRompecabezas(Imagen)).

% si tiene más partes su atractivo es 0.
nivelDeAtractivoPorTipo(NumeroDeFigurita, esRompecabezas(Imagen), 0):-
    findall(NumeroDeFigurita, figurita(NumeroDeFigurita, esRompecabezas(Imagen)), PartesDelRompecabezas),
    length(PartesDelRompecabezas,CantidadDePartes),
    CantidadDePartes > 2.


% 6) Relacionar a una persona con la imagen más atractiva de las figuritas que tiene.

imagenMasAtractiva(Imagen, Coleccionista):-
    queFiguritasTiene(Coleccionista, Figuritas),
    member(FiguritaMasAtractiva, Figuritas),
    forall(tieneFigurita(Coleccionista, OtraFigurita, _), figuritaGanadora(FiguritaMasAtractiva, OtraFigurita)),
    figurita(FiguritaMasAtractiva, Imagen).

figuritaGanadora(FiguritaMasAtractiva, OtraFigurita):-
    nivelDeAtractivo(FiguritaMasAtractiva, AtractivoMasAlto),
    nivelDeAtractivo(OtraFigurita, OtroAtractivo),
    AtractivoMasAlto >= OtroAtractivo.

% 7) Para una persona, dado un paquete con figuritas o un canje posible con otra persona (en el que se detalla las figuritas que entrega cada uno) 
% saber qué tan interesante le resulta, 
% lo que se calcula como la sumatoria del atractivo de las imágenes de las figuritas que recibe la persona y que no tenga,
% más un plus de 20 puntos si allí se incluye alguna figurita rara.

%canje([2,4,7]).
%paqueteConFiguritas([5,8,9]).
% si es canje
queTanInteresante(Coleccionista, canje(FiguritasQueRecibe), Interes):-
    queFiguritasTiene(Coleccionista, Figuritas),
    yaLaTiene(FiguritasQueRecibe, Figuritas, LasQueNoTiene),
    calcularInteres(LasQueNoTiene, Figuritas, Interes).

% si es por paquete
queTanInteresante(Coleccionista, paquete(FiguritasQueRecibe), Interes):-
    queFiguritasTiene(Coleccionista, Figuritas),
    yaLaTiene(FiguritasQueRecibe, Figuritas, LasQueNoTiene),
    calcularInteres(LasQueNoTiene, Figuritas, Interes).

% si tiene una rara
calcularInteres(LasQueNoTiene, Figuritas, Interes):-
    findall(Atractivo, nivelDeAtractivoDeFigurita(Figuritas, Atractivo), ListaDeAtractivos),
    sumlist(ListaDeAtractivos, TotalDeAtractivo),
    esRara(FiguritaRara),
    member(FiguritaRara, LasQueNoTiene),
    Interes is TotalDeAtractivo + 20.

%si no tiene una rara
calcularInteres(LasQueNoTiene, Figuritas, Interes):-
    findall(Atractivo, nivelDeAtractivoDeFigurita(Figuritas, Atractivo), ListaDeAtractivos),
    sumlist(ListaDeAtractivos, Interes).

nivelDeAtractivoDeFigurita(Figuritas, Atractivo):-
    member(Figurita, Figuritas),
    nivelDeAtractivo(Figurita, Atractivo).

yaLaTiene([], _, []).  % caso base: no recibo nada → lista vacía

yaLaTiene([C|Recibe], Tiene, LasQueNoTiene) :-
    member(C, Tiene),                 % si ya la tiene
    yaLaTiene(Recibe, Tiene, LasQueNoTiene). % sigo sin guardarla

yaLaTiene([C|Recibe], Tiene, [C|LasQueNoTiene]) :-
    not(member(C, Tiene)),              % si no la tiene
    yaLaTiene(Recibe, Tiene, LasQueNoTiene).