
%figurita/3 (Número, Tipo (basica o brillante), Personajes). 
%   Ej: figurita(1, esBasica(), [myMelody, kitty])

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

tieneFigurita(Nombre, Figurita, Paquete):-
    coleccionista(Nombre, Paquete, _),
    member(Figurita, Paquete).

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
    tieneFigurita(Nombre, Figurita, Paquete1),
    tieneFigurita(Nombre, Figurita, Paquete2),
    Paquete1 \= Paquete2. 



% 3) Saber si una figurita es rara, que se cumple ante alguna de estas condiciones:
%nadie la consiguió en los primeros 2 paquetes que abrió,
%menos de la mitad de las personas que coleccionan las figuritas la consiguieron, y nadie la tiene repetida.

esRara(Figurita):-
    tieneFigurita(_, Figurita, _),
    not(laConsiguioRapido(Figurita)).

laConsiguioRapido(Figurita):-
    tieneFigurita(Nombre, Figurita, _),
    coleccionista(Nombre, Figuritas, paquete(NumeroDePaquete)),
    member(Figurita, Figuritas),
    NumeroDePaquete =< 2.

esRara(Figurita):-
    totalColeccionistas(Total),
    cantidadConFigurita(Figurita, Cuantos),
    Mitad is Total/2,
    Cuantos < Mitad,
    not(tieneRepetida(_, Figurita)).

 %findall se reemplaza por setof cuando no queres q se repitan elementos de la lista
totalColeccionistas(Total) :-
    setof(Nombre, coleccionista(Nombre, _, _), ListaColeccionistas),
    length(ListaColeccionistas, Total).

cantidadConFigurita(Figurita, Cuantos):- %se podria/ tendria q poner setof en vez de findall
    setof(Nombre, coleccionistasConFigurita(Nombre, Paquete, Figurita), ListaDeColeccionistasDeFigurita),
    length(ListaDeColeccionistasDeFigurita, Cuantos).

coleccionistasConFigurita(Nombre, Paquete, Figurita):-
    (coleccionista(Nombre, Paquete, _), 
    member(Figurita, Paquete)).
