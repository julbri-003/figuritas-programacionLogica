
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

%tieneFigurita(Nombre, Figurita, Paquete)-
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
    Cuantos < Total / 2,
    not(tieneRepetida(_, Figurita)).

% findall se reemplaza por setof cuando no queres q se repitan elementos de la lista
%totalColeccionistas(Total)- 
%    setof(Nombre, coleccionista(Nombre, _, _), ListaColeccionistas),
%    length(ListaColeccionistas, Total). 

totalColeccionistas(Total) :-
    findall(Nombre, coleccionista(Nombre, _, _), Nombres),
    sort(Nombres, Lista), % sort elimina repetidos y ordena
    length(Lista, Total).
    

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

nivelDeAtractivo(NumeroDeFigurita, Atractivo):-
    figurita(NumeroDeFigurita, Tipo),
    nivelDeAtractivoPorTipo(NumeroDeFigurita, Tipo, Atractivo).

% Si se trata de una imagen brillante, su atractivo es 5 multiplicado por la popularidad del personaje de la imagen,
nivelDeAtractivoPorTipo(NumeroDeFigurita, esBrillante(Personaje), Atractivo):-
    popularidad(Personaje, Popularidad),
    Atractivo is 5 * Popularidad.

% mientras que para las básicas es la suma de la popularidad de cada personaje que aparezca.
nivelDeAtractivoPorTipo(NumeroDeFigurita, esBasica(Personajes), Atractivo):-
    findall(Popularidad, popularidadDelPersonaje(Personajes, Popularidad), ListaDePopularidades),
    sumlist(ListaDePopularidades, Atractivo).

popularidadDelPersonaje(Personajes, Popularidad):-
    member(Personaje, Personajes), %esto no es como usar member en findall?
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

%canje([fig q recibe], [fig q entrega]).
%paqueteConFiguritas([5,8,9]).
% si es canje
esInteresante(Coleccionista, canje(FiguritasQueRecibe, _), Interes):-
    queFiguritasTiene(Coleccionista, Figuritas),
    findall(FiguritaNueva, figuritaNueva(FiguritaNueva, Coleccionista, FiguritasQueRecibe), FiguritasNuevas),
    interes(FiguritasNuevas, Interes).

% si es por paquete
esInteresante(Coleccionista, paquete(FiguritasQueRecibe), Interes):-
    queFiguritasTiene(Coleccionista, Figuritas),
    findall(FiguritaNueva, figuritaNueva(FiguritaNueva, Coleccionista, FiguritasQueRecibe), FiguritasNuevas),
    interes(FiguritasNuevas, Interes).

figuritaNueva(FiguritaNueva, Coleccionista, FiguritasQueRecibe) :-
    member(FiguritaNueva, FiguritasQueRecibe ),
    queFiguritasTiene(Coleccionista, FiguritasQueTiene),
    not(member(FiguritaNueva, FiguritasQueTiene)).

% si tiene una rara
interes(FiguritasNuevas, Interes):-
    findall(Atractivo, nivelDeAtractivoDeFigurita(FiguritasNuevas, Atractivo), ListaDeAtractivos),
    sumlist(ListaDeAtractivos, TotalDeAtractivo),
    esRara(FiguritaRara),
    member(FiguritaRara, FiguritasNuevas),
    Interes is TotalDeAtractivo + 20.

%si no tiene una rara
interes(FiguritasNuevas, Interes):-
    findall(Atractivo, nivelDeAtractivoDeFigurita(FiguritasNuevas, Atractivo), ListaDeAtractivos),
    sumlist(ListaDeAtractivos, Interes).

nivelDeAtractivoDeFigurita(Figuritas, Atractivo):-
    member(Figurita, Figuritas),
    nivelDeAtractivo(Figurita, Atractivo).

% 8) Queremos hacer un análisis elemental sobre canjes posibles y paquetes nuevos, que consiste en ver si es válido, 
% lo que implica que ambas personas tienen las figuritas que dicen dar en el caso de un canje, y que las figuritas 
% existen en el album en el caso de un paquete.

%canje
canjeValido(Coleccionista, Donador, canje(FiguritasQueRecibe, FiguritasQueEntrega)):-
    queFiguritasTiene(Coleccionista, FiguritasDelColeccionista),
    queFiguritasTiene(Donador, FiguritasDelDonador),
    forall(member(Figurita, FiguritasQueEntrega), member(Figurita, FiguritaDelColeccionista)),
    forall(member(Figurita2, FiguritasQueRecibe), member(Figurita2, FiguritaDelDonador)).

%paquete
paqueteValido(paqueteConFiguritas(Figuritas)):-
    forall(member(NumeroDeFigurita, Figuritas), figurita(NumeroDeFigurita, _)).

% 9) Verificar si una persona hace negocio con un canje, si a partir de dicho canje consigue alguna figurita valiosa, 
% y todas las figuritas que le da a la otra persona en ese canje no son valiosas.

esNegocio(Coleccionista, canje(FiguritasQueRecibe, FiguritasQueEntrega)):-
    member(FiguritaValiosa, FiguritasQueRecibe),
    esValiosa(FiguritaValiosa),
    not(tieneFigurita(Coleccionista, FiguritaValiosa, _)),
    forall(member(FiguritaNoValiosa, FiguritaQueEntrega), not(esValiosa(FiguritaNoValiosa))).

% 10) Saber si una persona necesita con urgencia una figurita, lo cual se cumple si le falta esa figurita y…
% o bien ya consiguió todas las restantes figuritas del álbum,
% o bien forma parte de un mismo rompecabezas de otra figurita que sí consiguió.

% tiene el resto del album
necesitaConUrgencia(Coleccionista, Figurita):-
    queFiguritasTieneSinRepes(Coleccionista , FiguritasQueTiene),
    not(member(Figurita , FiguritasQueTiene)),
    findall(NumeroDeFigurita , figurita(NumeroDeFigurita, _) , AlbumDeFiguritas),
    member(Figurita , AlbumDeFiguritas),
    length(AlbumDeFiguritas , CantidadDeFiguritasDelAlbum),
    length(FiguritasQueTiene , CantidadDeFiguritasQueTiene),
    CantidadDelAlbum is CantidadDeFiguritasDelAlbum -1,
    sonLoMismo(CantidadDelAlbum, CantidadDeFiguritasQueTiene ).

sonLoMismo(CantidadDelAlbum, CantidadDeFiguritasQueTiene ).

queFiguritasTieneSinRepes(Coleccionista, FiguritasQueTiene):-
    coleccionista(Nombre, _,_),
    setof(Figurita , tieneFigurita(Nombre , Figurita, _) , Figuritas).


%tiene ese rompecabezas
necesitaConUrgencia(Coleccionista, Figurita):-
    queFiguritasTiene(Coleccionista, FiguritasQueTiene),
    not(member(Figurita , FiguritasQueTiene)),
    member(FiguritaDelRompecabezas, FiguritasQueTiene),
    figurita(FiguritaDelRompecabezas, rompecabezas(Imagen)),
    figurita(Figurita, rompecabezas(Imagen)).

% 11) Saber si una persona es una amenaza, que será cierto si dado un conjunto de canjes hace negocio con alguno de ellos
% y además en todos estos canjes sale ganando, porque fue más interesante lo que obtuvo que lo que dio a cambio.

%[canje(), canje(), ...]
esUnaAmenaza(Coleccionista, Canjes):-
    coleccionista(Coleccionista, _,_),
    member(Canje, Canjes),
    esNegocio(Coleccionista, Canje),
    forall(member(OtroCanje, Canjes), saleGanando(Coleccionista, OtroCanje)).

saleGanando(Coleccionista, canje(FiguritasQueRecibe, FiguritasQueEntrega)):-
    esInteresante(Coleccionista, canje(FiguritasQueRecibe, _) , InteresQueRecibe),
    interes(FiguritasQueEntrega, InteresQueEntrega),
    InteresQueRecibe > InteresQueEntrega.

% 12) Encontrar los posibles canjes válidos que podría hacer una persona con otra para conseguir algunas figuritas,
% dando a cambio al menos una figurita que tenga repetida y teniendo en cuenta que la otra persona estaría dispuesta a hacer el canje
% según cuál (o cuáles) sean sus estilos de coleccionismo. Con que se verifique que la persona posea alguna de estos estilos es suficiente:

% clásico: No tiene ninguna de las figuritas que recibiría % las q le das no las puede tener
% descartador: Sólo estaría entregando figuritas repetidas % las q entrega ya las tiene repetidas
% cazafortunas: Alguna de las figuritas que recibiría es valiosa % das una figurita valiosa
% urgido: Recibiría al menos una figurita que necesita con urgencia 

%coleccionista(Estilo).
estiloColeccionista(flor, clasico).
estiloColeccionista(bobby, descartador).
estiloColeccionista(toto, cazafortunas).
estiloColeccionista(andy, urgido).

canjesValidos(Coleccionista , Donador , CanjesValidos):-
    estiloColeccionista(Donador, Estilo),
    canjesSegunEstilo(Estilo, Donador, Coleccionista, CanjesValidos).

%%%Estilo descartador
canjesSegunEstilo(descartador, Donador, Coleccionista, CanjesValidos):-
    findall(Repetida, tieneRepetida(Donador, Repetida), Repetidas), %lista de las que tiene repetida
    tieneRepetida(Coleccionista, RepetidaColeccionista),
    findall(CanjeValido, armarCanje(Repetidas, RepetidasColeccionista, CanjeValido), CanjesValidos).

armarCanje(Repetidas, RepetidaColeccionista, canje(Repetidas, FiguritasEntrega)):-
    member(RepetidaColeccionista, FiguritasQueEntrega),
    queFiguritasTiene(Coleccionista, FiguritasColeccionista),
    forall(member(Figurita, FiguritaEntrega), perteneceColeccionista(Figurita, FiguritasColeccionista) ).
    
perteneceColeccionista(Figurita, FiguritasColeccionista):-
    member(Figurita, FiguritasColeccionista),
    figurita(Figurita, _).


%Estilo Cazafortunas
canjesSegunEstilo(cazafortunas, Donador, Coleccionista, CanjesValidos):-
    queFiguritasTiene(Coleccionista, FiguritasColeccionista),
    queFiguritasTiene(Donador, FiguritasDonador),
    findall(CanjeValido, armarCanje2(FiguritasDonador, FiguritasColeccionista, CanjeValido), CanjesValidos).

armarCanje2(FiguritasDonador, FiguritasColeccionista, canje(FiguritaRecibe, FiguritaEntrega)):-
    member(FiguritaColeccionista, FiguritasColeccionista),
    esValiosa(FiguritaColeccionista),
    member(FiguritaColeccionista, FiguritaEntrega),
    forall(member(Figurita2, FiguritaEntrega), perteneceColeccionista(Figurita2, FiguritasColeccionista)),
    forall(member(Figurita, FiguritaReciba), perteneceColeccionista(Figurita, FiguritasDonador)).

%Estilo urgido
canjesSegunEstilo(urgido, Donador, Coleccionista, CanjesValidos):-
    queFiguritasTiene(Coleccionista, FiguritasColeccionista),
    queFiguritasTiene(Donador, FiguritasDonador),
    findall(CanjeValido, armarCanje3(FiguritasDonador, FiguritasColeccionista, CanjeValido), CanjesValidos).

armarCanje3(FiguritasDonador, FiguritasColeccionista, canje(FiguritaRecibe, FiguritaEntrega)):-
    member(FiguritaColeccionista, FiguritasColeccionista),
    necesitaConUrgencia(Donador, FiguritaColeccionista),
    member(FiguritaColeccionista, FiguritaEntrega),
    forall(member(Figurita2, FiguritaEntrega), perteneceColeccionista(Figurita2, FiguritasColeccionista)),
    forall(member(Figurita, FiguritaReciba), perteneceColeccionista(Figurita, FiguritasDonador)).


%Estilo clasico
canjesSegunEstilo(clasico, Donador, Coleccionista, CanjesValidos):-
    queFiguritasTiene(Coleccionista, FiguritasColeccionista),
    queFiguritasTiene(Donador, FiguritasDonador),
    findall(CanjeValido, armarCanje4(FiguritasDonador, FiguritasColeccionista, CanjeValido), CanjesValidos).

armarCanje4(FiguritasDonador, FiguritasColeccionista, canje(FiguritaRecibe, FiguritaEntrega)):-
    forall(member(Figurita2, FiguritaEntrega), not(member(Figurita2, FiguritasDonador))),
    forall(member(Figurita, FiguritaReciba), perteneceColeccionista(Figurita, FiguritasDonador)).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%

canjesValidos(Coleccionista, Donador, Canjes) :-
    estiloColeccionista(Donador, Estilo),
    queFiguritasTiene(Coleccionista, FiguritasColeccionista),
    queFiguritasTiene(Donador, FiguritasDonador),
    findall(canje([Recibe],[Entrega]),
        seleccionCanje(Estilo, Donador, FiguritasDonador, FiguritasColeccionista, Recibe, Entrega),
        Canjes).

seleccionCanje(Estilo, Donador, FiguritasDonador, FiguritasColeccionista, Recibe, Entrega):-
    member(Entrega, FiguritasColeccionista),
    member(Recibe, FiguritasDonador),
    cumpleEstilo(Estilo, Donador, [Recibe], [Entrega]).

cumpleEstilo(clasico, Donador, Recibe, _) :-
    queFiguritasTiene(Donador, FiguritasDonador),
    forall(member(Figurita, Recibe), not(member(Figurita, FiguritasDonador))).

cumpleEstilo(descartador, Donador, _, Entrega) :-
    forall(member(Figurita, Entrega), tieneRepetida(Donador, Figurita)).

cumpleEstilo(cazafortunas, _, Recibe, _) :-
    member(Figurita, Recibe), esValiosa(Figurita).

cumpleEstilo(urgido, Donador, Recibe, _) :-
    member(Figurita, Recibe), necesitaConUrgencia(Donador, Figurita).

%%%% si tuviera q cumplir todos se puede agregar algo asi, reemplazo cumpleEstilo por cumpleTodos
cumpleTodosLosEstilos(Donador, Recibe, Entrega) :-
    forall(estiloColeccionista(Donador, Estilo), cumpleEstilo(Estilo, Donador, Recibe, Entrega)).