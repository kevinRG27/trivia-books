#!/usr/bin/env python3
"""Build the mixed-question catalog."""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "assets" / "content" / "catalog.json"


def mc(qid: str, prompt: str, options: list[str], correct: int = 0) -> dict:
    return {
        "id": qid,
        "type": "multiple",
        "prompt": prompt,
        "options": options,
        "correctIndex": correct,
    }


def tf(qid: str, prompt: str, truth: bool) -> dict:
    return {
        "id": qid,
        "type": "boolean",
        "prompt": prompt,
        "options": ["Verdadero", "Falso"],
        "correctIndex": 0 if truth else 1,
    }


def complete(qid: str, prompt: str, answer: str, extra: list[str] | None = None) -> dict:
    return {
        "id": qid,
        "type": "complete",
        "prompt": prompt,
        "answer": answer,
        "acceptedAnswers": extra or [],
    }


def multi(qid: str, prompt: str, options: list[str], corrects: list[int]) -> dict:
    return {
        "id": qid,
        "type": "multi",
        "prompt": prompt,
        "options": options,
        "correctIndexes": corrects,
    }


def book(bid: str, title: str, year: int, questions: list[dict]) -> dict:
    return {
        "id": bid,
        "title": title,
        "year": year,
        "background": f"assets/backgrounds/{bid}.jpg",
        "questions": questions,
    }


catalog = {
    "authors": [
        {
            "id": "ggm",
            "name": "Gabriel García Márquez",
            "country": "Colombia",
            "background": "assets/backgrounds/ggm.jpg",
            "books": [
                book(
                    "cien-anos",
                    "Cien años de soledad",
                    1967,
                    [
                        mc("cien-1", "¿Cómo se llama el pueblo donde transcurre la novela?", ["Macondo", "Comala", "Santa María", "Yoknapatawpha"]),
                        tf("cien-2", "José Arcadio Buendía funda Macondo junto con Úrsula Iguarán.", True),
                        complete("cien-3", "El coronel Aureliano Buendía fabricaba ____ de oro.", "pescaditos", ["pescaditos de oro", "pececitos"]),
                        multi("cien-4", "Selecciona personajes de la familia Buendía.", ["Úrsula Iguarán", "Remedios, la bella", "Horacio Oliveira", "Aureliano Buendía"], [0, 1, 3]),
                        mc("cien-5", "¿Qué fenómeno castiga a Macondo durante casi cinco años?", ["Una lluvia incesante", "Una sequía total", "Una nevada permanente", "Un huracán continuo"]),
                        tf("cien-6", "Melquíades lleva a Macondo el cinematógrafo como gran invento.", False),
                        complete("cien-7", "La matriarca que sostiene a la familia se llama Úrsula ____.", "Iguarán", ["Iguaran"]),
                        multi("cien-8", "Selecciona hechos de la novela.", ["Remedios asciende al cielo", "Macondo es un puerto de Noruega", "Hay pergaminos de Melquíades", "El coronel firma 32 guerras"], [0, 2]),
                    ],
                ),
                book(
                    "amor-colera",
                    "El amor en los tiempos del cólera",
                    1985,
                    [
                        mc("amor-1", "¿Quién espera más de cincuenta años para declarar su amor a Fermina Daza?", ["Florentino Ariza", "Juvenal Urbino", "Lotario Thugut", "Jeremiah de Saint-Amour"]),
                        tf("amor-2", "Fermina Daza se casa en su juventud con el doctor Juvenal Urbino.", True),
                        complete("amor-3", "Florentino trabaja durante décadas en la compañía ____ del Caribe.", "fluvial"),
                        multi("amor-4", "Selecciona oficios o roles de Florentino.", ["Telegrafista", "Médico rural", "Escribiente", "Capitán de puerto"], [0, 2]),
                        mc("amor-5", "¿Qué enfermedad funciona como metáfora del amor?", ["El cólera", "La malaria", "La tuberculosis", "La fiebre amarilla"]),
                        tf("amor-6", "Juvenal Urbino muere al caer de una escalera mientras intenta atrapar un loro.", True),
                        complete("amor-7", "Al final, el barco iza la bandera del ____ para navegar sin escalas.", "cólera", ["colera"]),
                        multi("amor-8", "Selecciona elementos de la historia.", ["Una espera amorosa de décadas", "Un viaje fluvial", "Un duelo medieval", "El Caribe colombiano"], [0, 1, 3]),
                    ],
                ),
            ],
        },
        {
            "id": "allende",
            "name": "Isabel Allende",
            "country": "Chile",
            "background": "assets/backgrounds/allende.jpg",
            "books": [
                book(
                    "casa-espiritus",
                    "La casa de los espíritus",
                    1982,
                    [
                        mc("casa-1", "¿Cómo se llama el patriarca de la familia Trueba?", ["Esteban Trueba", "Jaime Trueba", "Nicolás Trueba", "Pedro Tercero García"]),
                        tf("casa-2", "Clara puede hablar con espíritus y mover objetos.", True),
                        complete("casa-3", "La hija de Esteban y Clara se llama ____.", "Blanca"),
                        multi("casa-4", "Selecciona mujeres de la saga Trueba.", ["Clara", "Blanca", "Alba", "La Maga"], [0, 1, 2]),
                        mc("casa-5", "¿Qué fundo administra Esteban Trueba?", ["Las Tres Marías", "La Hacienda Grande", "El Paraíso", "Santa Clara"]),
                        tf("casa-6", "Isabel Allende nació en Perú.", False),
                        complete("casa-7", "Alba es la ____ de Clara.", "nieta"),
                        multi("casa-8", "Selecciona hechos del final de la novela.", ["Ocurre un golpe militar", "Alba sufre prisión", "Macondo se inunda", "Esteban enfrenta las consecuencias de su poder"], [0, 1, 3]),
                    ],
                )
            ],
        },
        {
            "id": "borges",
            "name": "Jorge Luis Borges",
            "country": "Argentina",
            "background": "assets/backgrounds/borges.jpg",
            "books": [
                book(
                    "ficciones",
                    "Ficciones",
                    1944,
                    [
                        mc("fic-1", "¿En qué cuento un hombre reescribe el Quijote palabra por palabra?", ["Pierre Menard, autor del Quijote", "Tlön, Uqbar, Orbis Tertius", "El Sur", "La muerte y la brújula"]),
                        tf("fic-2", "Tlön es un mundo inventado que aparece en Ficciones.", True),
                        complete("fic-3", "La biblioteca infinita del relato célebre es la biblioteca de ____.", "Babel"),
                        multi("fic-4", "Selecciona temas recurrentes de Ficciones.", ["Laberintos", "Infinitos", "Recetas de cocina", "Mundos posibles"], [0, 1, 3]),
                        mc("fic-5", "¿Quién persigue crímenes ligados a letras del Nombre?", ["Erik Lönnrot", "Scharlach", "Treviranus", "Dunraven"]),
                        tf("fic-6", "Borges nació en Montevideo.", False),
                        complete("fic-7", "El jardín de senderos que se bifurcan es un laberinto ____.", "temporal", ["del tiempo"]),
                        multi("fic-8", "Selecciona relatos de Ficciones.", ["El Sur", "La muerte y la brújula", "Emma Zunz", "Tlön, Uqbar, Orbis Tertius"], [0, 1, 3]),
                    ],
                ),
                book(
                    "aleph",
                    "El Aleph",
                    1949,
                    [
                        mc("aleph-1", "¿Dónde encuentra el narrador el Aleph?", ["En el sótano de una casa de Buenos Aires", "En una biblioteca de París", "En el desierto", "En un barco"]),
                        tf("aleph-2", "Carlos Argentino Daneri es el dueño de la casa donde está el Aleph.", True),
                        complete("aleph-3", "La mujer muerta que obsesiona al narrador se llama Beatriz ____.", "Viterbo"),
                        multi("aleph-4", "Selecciona relatos de El Aleph.", ["Emma Zunz", "La casa de Asterión", "Rayuela", "El muerto"], [0, 1, 3]),
                        mc("aleph-5", "¿Qué ve el narrador al contemplar el Aleph?", ["Todos los lugares del mundo al mismo tiempo", "Solo el pasado de Beatriz", "Un mapa de Argentina", "El rostro de Daneri"]),
                        tf("aleph-6", "Asterión es el minotauro.", True),
                        complete("aleph-7", "Al final, la casa de Daneri será ____.", "demolida", ["derribada"]),
                        multi("aleph-8", "Selecciona ideas asociadas al Aleph.", ["Un punto que contiene el todo", "La primera letra de un alfabeto sagrado", "Un barco ballenero", "Una visión simultánea del universo"], [0, 1, 3]),
                    ],
                ),
            ],
        },
        {
            "id": "cortazar",
            "name": "Julio Cortázar",
            "country": "Argentina",
            "background": "assets/backgrounds/cortazar.jpg",
            "books": [
                book(
                    "rayuela",
                    "Rayuela",
                    1963,
                    [
                        mc("ray-1", "¿Cómo se llama el protagonista de Rayuela?", ["Horacio Oliveira", "Traveler", "Morelli", "Gregorovius"]),
                        tf("ray-2", "La Maga es el apodo de la mujer que Oliveira busca en París.", True),
                        complete("ray-3", "La novela se divide principalmente entre París y ____.", "Buenos Aires", ["Buenos Aires"]),
                        multi("ray-4", "Selecciona elementos de Rayuela.", ["Club de la Serpiente", "Tablero de dirección", "Cementerio de libros olvidados", "Morelli"], [0, 1, 3]),
                        mc("ray-5", "¿Qué propone el Tablero de dirección?", ["Leer los capítulos en un orden no lineal", "Leer solo el final", "Saltar todos los diálogos", "Leer en voz alta"]),
                        tf("ray-6", "El título viene del juego infantil de la rayuela.", True),
                        complete("ray-7", "Al volver a Buenos Aires, Oliveira trabaja en un circo y luego en un ____.", "manicomio", ["asilo"]),
                        multi("ray-8", "Selecciona personajes de la novela.", ["Oliveira", "Talita", "Traveler", "Daniel Sempere"], [0, 1, 2]),
                    ],
                )
            ],
        },
        {
            "id": "vargas",
            "name": "Mario Vargas Llosa",
            "country": "Perú",
            "background": "assets/backgrounds/vargas.jpg",
            "books": [
                book(
                    "ciudad-perros",
                    "La ciudad y los perros",
                    1963,
                    [
                        mc("perros-1", "¿En qué institución transcurre la novela?", ["El Colegio Militar Leoncio Prado", "La Escuela Naval", "Un internado jesuita", "La Universidad de San Marcos"]),
                        tf("perros-2", "Ricardo Arana recibe el apodo de el Esclavo.", True),
                        complete("perros-3", "El líder del Círculo es conocido como el ____.", "Jaguar"),
                        multi("perros-4", "Selecciona apodos de cadetes.", ["El Esclavo", "El Jaguar", "El Poeta", "La Maga"], [0, 1, 2]),
                        mc("perros-5", "¿Qué hurto desencadena el conflicto central?", ["El robo de un examen de química", "El robo de un fusil", "El robo de dinero del rancho", "El robo de cartas"]),
                        tf("perros-6", "La novela se ambienta en Cusco.", False),
                        complete("perros-7", "Alberto, el Poeta, escribe novelitas ____ para sus compañeros.", "eróticas", ["eroticas"]),
                        multi("perros-8", "Selecciona hechos de la novela.", ["Muere el Esclavo", "Hay un código de silencio", "Macondo se funda", "Lima es el escenario urbano"], [0, 1, 3]),
                    ],
                )
            ],
        },
        {
            "id": "neruda",
            "name": "Pablo Neruda",
            "country": "Chile",
            "background": "assets/backgrounds/neruda.jpg",
            "books": [
                book(
                    "veinte-poemas",
                    "Veinte poemas de amor y una canción desesperada",
                    1924,
                    [
                        mc("neruda-1", "¿A qué edad publicó Neruda este libro?", ["19 años", "25 años", "30 años", "16 años"]),
                        tf("neruda-2", "El verdadero nombre de Neruda era Ricardo Eliécer Neftalí Reyes Basoalto.", True),
                        complete("neruda-3", "Neruda nació en la ciudad chilena de ____.", "Parral"),
                        multi("neruda-4", "Selecciona rasgos del libro.", ["Poemas de amor", "Una canción desesperada", "Un tratado de química", "Tono de pérdida amorosa"], [0, 1, 3]),
                        mc("neruda-5", "¿Qué premio Nobel recibió Neruda en 1971?", ["Literatura", "Paz", "Química", "Física"]),
                        tf("neruda-6", "La Canción desesperada celebra una victoria militar.", False),
                        complete("neruda-7", "El libro reúne veinte poemas de amor y una canción ____.", "desesperada"),
                        multi("neruda-8", "Selecciona imágenes frecuentes en estos poemas.", ["La noche", "El mar", "Rascacielos de Manhattan", "El cuerpo amado"], [0, 1, 3]),
                    ],
                )
            ],
        },
        {
            "id": "zafon",
            "name": "Carlos Ruiz Zafón",
            "country": "España",
            "background": "assets/backgrounds/zafon.jpg",
            "books": [
                book(
                    "principe-niebla",
                    "El príncipe de la niebla",
                    1993,
                    [
                        mc("niebla-1", "¿En qué tipo de lugar se instala la familia al inicio?", ["Un pueblo costero", "Una capital europea", "Un desierto", "Una estación espacial"]),
                        tf("niebla-2", "Este libro abre la llamada Trilogía de la niebla.", True),
                        complete("niebla-3", "El título habla de un príncipe de la ____.", "niebla"),
                        multi("niebla-4", "Selecciona elementos típicos de esta novela juvenil.", ["Misterio", "Costa", "Niebla", "Manual de química"], [0, 1, 2]),
                        mc("niebla-5", "¿Qué premio recibió esta primera novela?", ["El premio Edebé", "El Nobel", "El Cervantes", "El Planeta de adultos"]),
                        tf("niebla-6", "La historia ocurre en el Macondo de García Márquez.", False),
                        complete("niebla-7", "Zafón publicó esta novela en ____.", "1993"),
                        multi("niebla-8", "Selecciona libros de la Trilogía de la niebla.", ["El príncipe de la niebla", "El palacio de la medianoche", "Las luces de septiembre", "Rayuela"], [0, 1, 2]),
                    ],
                ),
                book(
                    "palacio-medianoche",
                    "El palacio de la medianoche",
                    1994,
                    [
                        mc("palacio-1", "¿A qué ciclo juvenil pertenece este libro?", ["La Trilogía de la niebla", "El cementerio de los libros olvidados", "Ficciones", "Rayuela"]),
                        tf("palacio-2", "Es la segunda novela de Carlos Ruiz Zafón.", True),
                        complete("palacio-3", "El título menciona un palacio de la ____.", "medianoche"),
                        multi("palacio-4", "Selecciona rasgos de la novela.", ["Aventura", "Misterio", "Ambientación exótica", "Manual escolar"], [0, 1, 2]),
                        mc("palacio-5", "¿En qué año se publicó?", ["1994", "2001", "1982", "2016"]),
                        tf("palacio-6", "El protagonista es Daniel Sempere.", False),
                        complete("palacio-7", "El autor de este libro es Carlos Ruiz ____.", "Zafón", ["Zafon"]),
                        multi("palacio-8", "Selecciona libros juveniles de Zafón.", ["Marina", "El palacio de la medianoche", "El Aleph", "El príncipe de la niebla"], [0, 1, 3]),
                    ],
                ),
                book(
                    "luces-septiembre",
                    "Las luces de septiembre",
                    1995,
                    [
                        mc("luces-1", "¿Qué cierra este libro dentro de la obra juvenil de Zafón?", ["La Trilogía de la niebla", "La tetralogía del cementerio", "Ficciones", "Cien años de soledad"]),
                        tf("luces-2", "Las luces de septiembre se publicó en 1995.", True),
                        complete("luces-3", "El título habla de las luces de ____.", "septiembre"),
                        multi("luces-4", "Selecciona elementos de atmósfera de esta novela.", ["Costa", "Misterio", "Aislamiento", "Recetario"], [0, 1, 2]),
                        mc("luces-5", "¿En qué idioma se escribió originalmente?", ["Español", "Inglés", "Francés", "Catalán únicamente"]),
                        tf("luces-6", "Es el último libro de la saga del cementerio de los libros olvidados.", False),
                        complete("luces-7", "Junto con El príncipe de la niebla y El palacio de la medianoche forma la trilogía de la ____.", "niebla"),
                        multi("luces-8", "Selecciona novelas juveniles de Zafón.", ["Las luces de septiembre", "Marina", "La ciudad de vapor", "El príncipe de la niebla"], [0, 1, 3]),
                    ],
                ),
                book(
                    "marina",
                    "Marina",
                    1999,
                    [
                        mc("marina-1", "¿Cómo se llama la muchacha que da título a la novela?", ["Marina", "Bea", "Clara", "Alicia"]),
                        tf("marina-2", "Marina es una novela juvenil publicada antes de La sombra del viento.", True),
                        complete("marina-3", "La historia transcurre en la Barcelona de finales de los años ____.", "setenta", ["70"]),
                        multi("marina-4", "Selecciona elementos de Marina.", ["Misterio gótico", "Barcelona", "Una estación o entorno abandonado", "Macondo"], [0, 1, 2]),
                        mc("marina-5", "¿Quién es el narrador adolescente?", ["Óscar Drai", "Daniel Sempere", "David Martín", "Fermín Romero"]),
                        tf("marina-6", "Marina forma parte de la tetralogía adulta del cementerio.", False),
                        complete("marina-7", "El apellido del narrador es ____.", "Drai"),
                        multi("marina-8", "Selecciona libros de Zafón anteriores a 2001.", ["Marina", "El príncipe de la niebla", "Las luces de septiembre", "El laberinto de los espíritus"], [0, 1, 2]),
                    ],
                ),
                book(
                    "sombra-viento",
                    "La sombra del viento",
                    2001,
                    [
                        mc("sombra-1", "¿Cómo se llama el niño que descubre un libro de Julián Carax?", ["Daniel Sempere", "David Martín", "Fermín Romero de Torres", "Óscar Drai"]),
                        tf("sombra-2", "El Cementerio de los Libros Olvidados aparece en esta novela.", True),
                        complete("sombra-3", "El autor maldito que Daniel intenta salvar se llama Julián ____.", "Carax"),
                        multi("sombra-4", "Selecciona personajes de La sombra del viento.", ["Daniel Sempere", "Fermín Romero de Torres", "Bea", "Horacio Oliveira"], [0, 1, 2]),
                        mc("sombra-5", "¿En qué ciudad transcurre principalmente la novela?", ["Barcelona", "Madrid", "París", "Buenos Aires"]),
                        tf("sombra-6", "Laín Coubert es una figura amenazante ligada a la destrucción de libros.", True),
                        complete("sombra-7", "La librería de la familia es la de los ____.", "Sempere"),
                        multi("sombra-8", "Selecciona libros de la tetralogía adulta.", ["La sombra del viento", "El juego del ángel", "El prisionero del cielo", "Marina"], [0, 1, 2]),
                    ],
                ),
                book(
                    "juego-angel",
                    "El juego del ángel",
                    2008,
                    [
                        mc("juego-1", "¿Quién es el protagonista escritor de esta novela?", ["David Martín", "Daniel Sempere", "Julián Carax", "Óscar Drai"]),
                        tf("juego-2", "El juego del ángel es una precuela ambientada en la Barcelona de entreguerras.", True),
                        complete("juego-3", "El protagonista se llama David ____.", "Martín", ["Martin"]),
                        multi("juego-4", "Selecciona elementos de la novela.", ["Un pacto editorial inquietante", "Barcelona", "David Martín", "Macondo"], [0, 1, 2]),
                        mc("juego-5", "¿En qué año se publicó?", ["2008", "2001", "1993", "2020"]),
                        tf("juego-6", "La historia ocurre en el colegio Leoncio Prado.", False),
                        complete("juego-7", "Esta novela pertenece a la saga El cementerio de los libros ____.", "olvidados"),
                        multi("juego-8", "Selecciona oficios o roles de David Martín.", ["Escritor", "Autor de folletines", "Cadete militar", "Habitante de Barcelona"], [0, 1, 3]),
                    ],
                ),
                book(
                    "prisionero-cielo",
                    "El prisionero del cielo",
                    2011,
                    [
                        mc("prisionero-1", "¿Qué personaje vuelve al centro de la historia?", ["Daniel Sempere", "David Martín únicamente", "Horacio Oliveira", "Aureliano Buendía"]),
                        tf("prisionero-2", "La novela retoma secretos de la posguerra en Barcelona.", True),
                        complete("prisionero-3", "El título habla de un prisionero del ____.", "cielo"),
                        multi("prisionero-4", "Selecciona elementos de la novela.", ["Fermín", "Daniel Sempere", "Barcelona", "Macondo"], [0, 1, 2]),
                        mc("prisionero-5", "¿En qué año se publicó?", ["2011", "1999", "1924", "1985"]),
                        tf("prisionero-6", "Es el primer libro juvenil de Zafón.", False),
                        complete("prisionero-7", "Forma parte de la tetralogía El cementerio de los libros ____.", "olvidados"),
                        multi("prisionero-8", "Selecciona libros posteriores a La sombra del viento.", ["El juego del ángel", "El prisionero del cielo", "El laberinto de los espíritus", "Marina"], [0, 1, 2]),
                    ],
                ),
                book(
                    "laberinto-espiritus",
                    "El laberinto de los espíritus",
                    2016,
                    [
                        mc("laberinto-1", "¿Qué cierra esta novela dentro de la obra adulta de Zafón?", ["La tetralogía del cementerio", "La trilogía de la niebla", "Ficciones", "Rayuela"]),
                        tf("laberinto-2", "Alicia Gris es una figura central de esta novela.", True),
                        complete("laberinto-3", "El título habla de un laberinto de los ____.", "espíritus", ["espiritus"]),
                        multi("laberinto-4", "Selecciona personajes ligados a esta entrega.", ["Alicia Gris", "Daniel Sempere", "Fermín", "La Maga"], [0, 1, 2]),
                        mc("laberinto-5", "¿En qué año se publicó?", ["2016", "2001", "1994", "1967"]),
                        tf("laberinto-6", "Es una novela de Pablo Neruda.", False),
                        complete("laberinto-7", "La investigadora protagonista se llama Alicia ____.", "Gris"),
                        multi("laberinto-8", "Selecciona escenarios o motivos de la saga.", ["Barcelona", "Libros olvidados", "Secretos familiares", "Macondo"], [0, 1, 2]),
                    ],
                ),
                book(
                    "ciudad-vapor",
                    "La ciudad de vapor",
                    2020,
                    [
                        mc("vapor-1", "¿Qué tipo de libro es La ciudad de vapor?", ["Una recopilación de relatos", "Una novela policial de Borges", "Un poemario", "Un manual escolar"]),
                        tf("vapor-2", "El libro funciona como homenaje y epílogo al universo del cementerio.", True),
                        complete("vapor-3", "Uno de los relatos más conocidos se titula Rosa de ____.", "fuego"),
                        multi("vapor-4", "Selecciona relatos incluidos en el volumen.", ["Rosa de fuego", "Gaudí en Manhattan", "Blanca y el adiós", "El Aleph"], [0, 1, 2]),
                        mc("vapor-5", "¿En qué año se publicó?", ["2020", "2001", "1993", "1963"]),
                        tf("vapor-6", "La ciudad de vapor es una novela de Isabel Allende.", False),
                        complete("vapor-7", "El título habla de una ciudad de ____.", "vapor"),
                        multi("vapor-8", "Selecciona rasgos del libro.", ["Cuentos", "Universo de Zafón", "Barcelona literaria", "Realismo militar de Lima"], [0, 1, 2]),
                    ],
                ),
            ],
        },
    ]
}


def main() -> None:
    OUT.write_text(json.dumps(catalog, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    authors = catalog["authors"]
    books = sum(len(author["books"]) for author in authors)
    questions = sum(len(book["questions"]) for author in authors for book in author["books"])
    print(f"authors={len(authors)} books={books} questions={questions}")


if __name__ == "__main__":
    main()
