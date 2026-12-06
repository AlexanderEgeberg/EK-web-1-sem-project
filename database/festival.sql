--
-- PostgreSQL database dump
--

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-01 14:35:42 CET

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 5 (class 2615 OID 41363)
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

--
-- TOC entry 3883 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA public IS '';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 41364)
-- Name: artists; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.artists (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    country character varying(60),
    bio text
);


ALTER TABLE public.artists OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 41371)
-- Name: artists_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.artists ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.artists_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: artist_genre; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.artist_genre (
    artist_id integer NOT NULL,
    genre_id integer NOT NULL
);


ALTER TABLE public.artist_genre OWNER TO postgres;


--
-- TOC entry 221 (class 1259 OID 41372)
-- Name: concerts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.concerts (
    id integer NOT NULL,
    artist_id integer NOT NULL,
    stage_id integer NOT NULL,
    starts_at timestamp without time zone NOT NULL,
    ends_at timestamp without time zone
);


ALTER TABLE public.concerts OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 41379)
-- Name: concerts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.concerts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.concerts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: genres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genres (
    id integer NOT NULL,
    genre character varying(60) NOT NULL
);


ALTER TABLE public.genres OWNER TO postgres;

--
-- Name: genres_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.genres ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.genres_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 223 (class 1259 OID 41380)
-- Name: guests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.guests (
    id integer NOT NULL,
    first_name character varying(60) NOT NULL,
    last_name character varying(60) NOT NULL,
    email character varying(100) NOT NULL,
    wristband_id integer NOT NULL
);


ALTER TABLE public.guests OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 41387)
-- Name: guests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.guests ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.guests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 41388)
-- Name: program; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.program (
    guest_id integer NOT NULL,
    concert_id integer NOT NULL
);


ALTER TABLE public.program OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 41394)
-- Name: stages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stages (
    id integer NOT NULL,
    name character varying(60) NOT NULL,
    capacity integer NOT NULL
);


ALTER TABLE public.stages OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 41400)
-- Name: stages_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.stages ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.stages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 229 (class 1259 OID 41550)
-- Name: wristbands; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wristbands (
    id integer NOT NULL,
    type character varying(60) NOT NULL
);


ALTER TABLE public.wristbands OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 41549)
-- Name: wristband_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.wristbands ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.wristband_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 3867 (class 0 OID 41364)
-- Dependencies: 219
-- Data for Name: artists; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (1, 'Aphaca', 'Denmark', 'Aphaca make music for the hours between late night and early morning. Their songs are hazy, warm and a little melancholic, built from soft synths and whispered vocals. A quiet gem worth discovering before everyone else does.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (2, 'Boy With Apple', 'Denmark', 'Boy With Apple write indie pop that feels like a summer afternoon with friends. Jangly guitars, catchy hooks and lyrics about growing up keep the crowd singing along. Their shows are loose, playful and full of smiles.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (3, 'Bye Bye Brenda', 'Denmark', 'Bye Bye Brenda are loud, sweaty and proud of it. The band plays scrappy garage punk with big choruses and even bigger energy. Expect a mosh pit before the second song is over.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (4, 'FAKETHIAS', 'Denmark', 'FAKETHIAS is a producer who blends club beats with dreamy melodies and chopped-up vocals. The sets move from soft and emotional to full-on dancefloor in a heartbeat. Perfect for anyone who likes to dance with their eyes closed.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (5, 'Ki!', 'Denmark', 'Ki! makes bold, colourful pop with a punk attitude. The songs are short, sharp and impossible to sit still to. On stage the exclamation mark in the name makes perfect sense.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (6, 'Lea Eyðbjørg', 'Faroe Islands', 'Lea Eyðbjørg brings the wild nature of the Faroe Islands into her songs. Her voice is clear and fragile, carried by acoustic guitar and soft atmospheric layers. A concert that feels like a deep breath of sea air.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (7, 'Merro8', 'Denmark', 'Merro8 is a young rapper with sharp lyrics and a laid-back flow. The tracks mix heavy bass with personal stories about friendship, doubt and ambition. A name that is quickly growing in the Danish underground.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (8, 'Mumle', 'Denmark', 'Mumle sing in Danish about small moments that suddenly feel big. The music is gentle and intimate, with soft vocals and warm guitars. A show for anyone who loves lyrics that hit close to home.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (9, 'Soap Horse', 'Denmark', 'Soap Horse play noisy, quirky indie rock that never takes itself too seriously. The guitars are fuzzy, the rhythms are odd and the humour is everywhere. Weird in the best possible way.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (10, 'Vægtløs', 'Denmark', 'Vægtløs means weightless, and that is exactly how the music feels. Floating synths, slow beats and soft Danish vocals create a dreamy space to get lost in. Ideal for a late afternoon on the grass.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (11, 'GRÓA', 'Iceland', 'GRÓA is an Icelandic trio making raw, energetic and slightly chaotic punk. Their shows are full of shouting, laughter and surprising turns. They prove that punk can be both angry and joyful at the same time.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (12, 'HILLARI', 'Denmark', 'HILLARI writes catchy, confident pop songs with a modern R&B touch. Big vocals and smooth production make every track feel ready for the radio. A rising star with a lot of charisma on stage.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (13, 'J. Ludvig III', 'Denmark', 'J. Ludvig III is a songwriter with a vintage soul and a modern twist. His songs lean on piano, warm bass and storytelling lyrics. Charming, a little nostalgic and very easy to fall for.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (14, 'Karoline Funder', 'Denmark', 'Karoline Funder writes honest folk-pop songs about love, loss and everything in between. Her voice is warm and close, like she is singing just for you. A calm and beautiful break in the festival chaos.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (15, 'Molina', 'Denmark', 'Molina combines electronic beats with soulful vocals and Latin-inspired rhythms. The music is warm, groovy and made for moving your hips. A colourful addition to the Rising stage.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (16, 'Rosa Faenskap', 'Norway', 'Rosa Faenskap is a Norwegian punk band with a lot to say and no time to waste. Fast songs, sharp political lyrics and an unstoppable energy define their shows. Bring earplugs and an open mind.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (17, 'Tex', 'Denmark', 'Tex is a young Danish rapper with a playful style and a talent for catchy hooks. The beats bounce, the lyrics are cheeky and the crowd is always invited to join in. Pure good vibes from start to finish.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (18, 'Wicky', 'Denmark', 'Wicky makes bedroom pop that grew too big for the bedroom. Soft guitars, lo-fi beats and sweet melodies make the songs feel like a diary set to music. Relaxed, honest and very charming.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (19, 'Wedding', 'Denmark', 'Wedding are a band that turns every concert into a celebration. Their indie rock is upbeat and romantic, with big singalong choruses. Come for the name, stay for the party.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (20, 'BÆNCH', 'Denmark', 'BÆNCH play heavy, groovy rock with a dark sense of humour. Thick riffs and pounding drums make the ground shake under your feet. A band that sounds best at maximum volume.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (21, 'Bette', 'Denmark', 'Bette writes delicate pop songs with a strong sense of melody. Her lyrics are personal and poetic, wrapped in soft keys and gentle beats. A voice that makes you stop and listen.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (22, 'L1NA', 'Denmark', 'L1NA blends hyperpop, club music and emotional lyrics into something completely her own. Glitchy beats, bright synths and auto-tuned vocals fill the room with energy. A glimpse of where pop music is heading.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (23, 'lúpína', 'Iceland', 'lúpína is an Icelandic artist making soft electronic pop inspired by nature and night skies. The songs are dreamy and fragile, with layers of synths and gentle vocals. Like watching the northern lights through headphones.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (24, 'Øyunn', 'Norway', 'Øyunn is a Norwegian singer-songwriter with a powerful and emotional voice. Her songs mix folk roots with modern pop production. Expect goosebumps and maybe a few tears.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (25, 'Sira Jovina', 'Denmark', 'Sira Jovina makes smooth R&B with a confident and personal touch. Her songs are about self-love, independence and late-night feelings. Silky vocals and a strong stage presence make her one to watch.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (26, 'Skt. DeLarge', 'Denmark', 'Skt. DeLarge is a rap collective with dark beats and fearless lyrics. Their shows are intense and loud, with the whole crew owning the stage together. Raw Danish hip-hop at its most energetic.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (27, 'Uden Ord', 'Denmark', 'Uden Ord means without words, and the band lets the music do the talking. Their instrumental post-rock builds slowly from quiet moments to huge explosions of sound. A concert you feel as much as you hear.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (28, 'Vilma Crow', 'Denmark', 'Vilma Crow writes moody indie songs with a dark, cinematic feel. Deep guitars and haunting vocals make every song sound like a scene from a film. Beautiful, mysterious and a little bit spooky.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (29, 'Von Quar', 'Denmark', 'Von Quar are a young band mixing jazz, funk and hip-hop into tight, groovy jams. Every show includes improvisation, so no two concerts are the same. Great musicianship with a lot of fun on top.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (30, 'Shaboozey', 'United States', 'Shaboozey grew up in Virginia listening to both hip-hop and country, and his music proves you never have to choose. With a deep voice, cowboy hat and huge singalong hits, he has become one of the biggest new names in modern country. Expect a party with boots on.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (31, 'Deftones', 'United States', 'Deftones have been one of the most influential heavy bands since the 1990s. They mix crushing guitars with dreamy, almost romantic melodies, and Chino Moreno''s voice moves between whispers and screams. A legendary live band that still sounds fresh.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (32, 'Charli XCX', 'United Kingdom', 'Charli XCX spent years shaping the sound of pop from the edges before taking over the mainstream with her album Brat. Her music is loud, clubby and full of attitude, and her shows feel like one massive rave. Wear something green and get ready to dance.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (33, 'Wet Leg', 'United Kingdom', 'Wet Leg started as two friends from the Isle of Wight writing funny songs for fun, and suddenly the whole world was listening. Their indie rock is witty, catchy and full of deadpan humour. Concerts with them are pure, sweaty joy.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (34, 'Fontaines D.C.', 'Ireland', 'Fontaines D.C. are five friends from Dublin who started out writing poetry together. Over the years their raw post-punk has grown into huge, emotional rock anthems. A band at the top of their game with a frontman you cannot take your eyes off.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (35, 'CA7RIEL & Paco Amoroso', 'Argentina', 'CA7RIEL and Paco Amoroso are childhood friends from Buenos Aires who make everything from funk and rock to trap and cumbia. Their shows are theatrical, funny and wildly energetic. You do not need to speak Spanish to have the time of your life.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (36, 'Mina Okabe', 'Denmark', 'Mina Okabe was born in Japan and moved to Denmark as a child. Her soft, jazzy pop songs about self-care and quiet feelings have found millions of listeners worldwide. A gentle, warm concert that feels like a hug.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (37, 'Tierra Whack', 'United States', 'Tierra Whack from Philadelphia is a rapper, singer and visual artist with a wonderfully strange imagination. Her songs are short, colourful and full of surprising ideas. Watching her live is like stepping into a cartoon with heavy bass.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (38, 'Kassa Overall', 'United States', 'Kassa Overall is a jazz drummer who thinks like a hip-hop producer. He mixes live jazz with beats, samples and rap, creating something both experimental and groovy. A concert for curious ears and dancing feet.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (39, 'Fat Dog', 'United Kingdom', 'Fat Dog from South London sound like a rave crashing into a punk show. Their music jumps between techno beats, wild saxophone and screaming vocals. Chaotic, hilarious and one of the most fun live bands around.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (40, 'Jinjer', 'Ukraine', 'Jinjer are a metal band from Ukraine known for their complex riffs and unbelievable vocals. Singer Tatiana Shmayluk switches between brutal growls and clean singing in an instant. A technical and emotional powerhouse on stage.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (41, 'Elias Rønnenfelt', 'Denmark', 'Elias Rønnenfelt is best known as the frontman of Copenhagen band Iceage. As a solo artist he explores a quieter, more poetic side, with folk and blues influences. Raw, honest and deeply Danish in spirit.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (42, 'Still House Plants', 'United Kingdom', 'Still House Plants are a trio from the UK who take rock music apart and put it back together in their own way. Broken rhythms, sharp guitars and a soulful voice make the songs feel both fragile and powerful. Not your average guitar band.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (43, 'Meridian Brothers', 'Colombia', 'Meridian Brothers is the playground of Colombian musician Eblis Álvarez. He takes classic Latin American styles like cumbia and salsa and twists them into something psychedelic and strange. Danceable, funny and full of surprises.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (44, 'Yaeger', 'Sweden', 'Yaeger is a Swedish artist making dark, atmospheric pop with an emotional edge. Her songs are full of deep synths and big feelings. Perfect for a melancholic dance in the dark.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (45, 'Kassi Valazza', 'United States', 'Kassi Valazza writes folk and country songs that feel timeless. Her warm voice and gentle guitar playing bring to mind dusty roads and quiet evenings. A calm and beautiful concert for slowing down.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (46, 'Shabjdeed', 'Palestine', 'Shabjdeed is a rapper from Ramallah and one of the leading voices in Palestinian hip-hop. His lyrics are sharp and personal, delivered in Arabic over dark, heavy beats. A strong and important voice from a new generation.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (47, 'Al Nather', 'Palestine', 'Al Nather is the producer behind many of the biggest tracks in the Palestinian rap scene. His beats are dark, bass-heavy and inspired by trap and electronic music. On stage he turns the room into a pulsing club.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (48, 'Duo Ruut', 'Estonia', 'Duo Ruut are two Estonian musicians who play a single traditional zither together. With their voices and the instrument they create haunting, hypnotic folk music. Simple, beautiful and unlike anything else at the festival.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (49, 'Moin', 'United Kingdom', 'Moin are a London trio making minimal, noisy rock with a hypnotic groove. Their songs build slowly with repeated patterns and sudden bursts of sound. Great for anyone who likes music that gets under your skin.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (50, 'Bright Eyes', 'United States', 'Bright Eyes is the band of Conor Oberst, one of the most beloved songwriters in indie folk. For more than two decades his honest and emotional songs have spoken to people who feel too much. A heartfelt concert full of shared memories.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (51, 'FKA twigs', 'United Kingdom', 'FKA twigs is a singer, dancer and artist who treats every show like a piece of art. Her music mixes experimental pop, R&B and electronic sounds with stunning choreography. One of the most visually breathtaking performances of the year.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (52, 'Stormzy', 'United Kingdom', 'Stormzy grew up in South London and became the face of British grime and rap. His music moves between hard-hitting bangers and heartfelt gospel-inspired songs. Expect a powerful, emotional and huge headline show.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (53, 'beabadoobee', 'United Kingdom', 'beabadoobee was born in the Philippines and grew up in London, writing songs in her bedroom. Her indie rock is full of nostalgic guitars and sweet, honest lyrics. A cosy yet loud concert that feels like being a teenager again.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (54, 'Knocked Loose', 'United States', 'Knocked Loose from Kentucky are one of the heaviest bands in modern hardcore. Their breakdowns are brutal and their shows are pure chaos in the best way. Stay at the back if you want to keep your shoes.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (55, 'Beth Gibbons', 'United Kingdom', 'Beth Gibbons is the unforgettable voice of Portishead. Her solo work is quiet, haunting and deeply personal, with orchestral arrangements and fragile songs. A rare and moving chance to hear one of music''s most special voices.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (56, 'Faye Webster', 'United States', 'Faye Webster from Atlanta makes laid-back indie pop with a touch of country and R&B. Her songs are funny, sad and relatable all at once. A chill concert that feels like a lazy Sunday.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (57, 'Arca', 'Venezuela', 'Arca is a Venezuelan producer and artist who has worked with names like Björk and Kanye West. Her music breaks every rule, mixing reggaeton, opera and experimental electronics. A wild, fearless and unforgettable show.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (58, 'Thee Sacred Souls', 'United States', 'Thee Sacred Souls are a trio from San Diego who sound like they stepped straight out of a 1960s soul record. Smooth vocals, sweet harmonies and warm grooves make every song feel like a slow dance. Bring someone you love.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (59, 'Amenra', 'Belgium', 'Amenra from Belgium are more than a metal band, they are an experience. Their concerts are slow, heavy and almost spiritual, with long silences and crushing waves of sound. Intense, emotional and cathartic.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (60, 'Baloji', 'Belgium', 'Baloji was born in Congo and raised in Belgium, and his music reflects both worlds. He mixes hip-hop, Afro-funk and soul with sharp lyrics and stylish visuals. A musician, poet and filmmaker with a lot to say.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (61, 'Jessica Pratt', 'United States', 'Jessica Pratt makes quiet, dreamy folk songs that feel like they come from another time. Her soft voice and gentle guitar create a magical, intimate atmosphere. Find a spot, close your eyes and drift away.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (62, 'D1MA', 'Denmark', 'D1MA is a Danish rapper making waves in the Copenhagen hip-hop scene. His music combines hard beats with personal stories about life in the city. One of the new names everyone is talking about.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (63, 'Alabaster DePlume', 'United Kingdom', 'Alabaster DePlume is a saxophonist and poet from Manchester with a gentle soul. His music is warm, spiritual jazz filled with kindness and encouraging words. A concert that leaves you feeling a little more hopeful.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (64, 'horsegiirL', 'Germany', 'horsegiirL is a DJ and producer from Berlin who always performs in a horse mask. Her music is happy, fast rave techno full of animal noises and big drops. Silly, euphoric and impossible not to dance to.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (65, 'Couch Slut', 'United States', 'Couch Slut from New York play noise rock that is loud, abrasive and intense. Their songs are dark and uncomfortable in a way that is strangely powerful. Not for the faint-hearted.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (66, 'Kwashibu Area Band', 'Ghana', 'Kwashibu Area Band are a group of Ghanaian musicians keeping the spirit of highlife and Afro-funk alive. Their music is joyful, groovy and full of horns. A guaranteed dance party under the summer sky.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (67, 'Arushi Jain', 'India', 'Arushi Jain is an Indian-born artist who combines modular synthesizers with Indian classical music. Her performances are slow, meditative and beautiful. A peaceful journey in the middle of a busy festival.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (68, 'Valentina Magaletti', 'Italy', 'Valentina Magaletti is an Italian drummer and percussionist who explores rhythm in creative ways. She uses all kinds of objects and instruments to build hypnotic soundscapes. A fascinating show for curious listeners.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (69, 'Nídia', 'Portugal', 'Nídia is a producer from Lisbon known for fast, raw club music inspired by African rhythms. Her tracks are full of energy and unusual beats. A DJ set that will keep your feet moving all night.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (70, 'Wisp', 'United States', 'Wisp is a young artist who became famous online for her heavy, dreamy shoegaze songs. Her music is full of thick guitars and soft, floating vocals. Loud and beautiful at the same time.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (71, 'Omar-S', 'United States', 'Omar-S is a Detroit legend in house and techno music. He has been making raw, soulful dance tracks for decades on his own record label. A DJ set for true dance music lovers.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (72, 'Kumo 99', 'Canada', 'Kumo 99 are a duo from Toronto who mix Japanese vocals with drum and bass and club beats. Their music is fast, futuristic and full of energy. A fun, hyperactive party on the dancefloor.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (73, 'Qing Madi', 'Nigeria', 'Qing Madi is a young Nigerian singer with a smooth and soulful voice. Her Afro-R&B songs are emotional and catchy, often about love and growing up. A rising star in African music.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (74, 'Tanner Adell', 'United States', 'Tanner Adell is a country-pop singer who mixes classic Nashville sounds with hip-hop attitude. Her songs are confident, fun and full of personality. She is changing what a country star can look and sound like.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (75, 'MC Dricka', 'Sweden', 'MC Dricka is a Swedish artist who makes playful, bouncy club rap. The tracks are short, funny and made for partying. A great show to start the night with friends.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (76, 'Soleima', 'Denmark', 'Soleima is a Danish electro-pop artist with a colourful and playful style. Her catchy songs mix bright synths with quirky lyrics. A cheerful and energetic concert that puts everyone in a good mood.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (77, 'MØ', 'Denmark', 'MØ is one of Denmark''s biggest pop exports, with global hits like Lean On. Her music mixes electro-pop with punk energy, and she is known for her wild stage presence. A proud homecoming on the Orange stage.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (78, 'Doechii', 'United States', 'Doechii from Florida is a rapper with a big personality and a bold, theatrical style. She won a Grammy for her mixtape Alligator Bites Never Heal and is one of hip-hop''s most exciting new voices. Expect sharp bars, dancing and drama.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (79, 'Olivia Rodrigo', 'United States', 'Olivia Rodrigo went from Disney actress to one of the biggest pop stars in the world. Her songs about heartbreak, jealousy and growing up are full of raw emotion and rock energy. A massive singalong from start to finish.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (80, 'Electric Callboy', 'Germany', 'Electric Callboy from Germany mix heavy metalcore with eurodance, techno and pure silliness. Their shows are full of costumes, jokes and huge breakdowns. Probably the most fun metal concert of the festival.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (81, 'The Hu', 'Mongolia', 'The Hu are a Mongolian band who combine traditional throat singing and horsehead fiddles with heavy rock. Their sound is powerful and unique, like warriors riding across the steppe. A truly epic live experience.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (82, 'Jamie xx', 'United Kingdom', 'Jamie xx is a producer and DJ, and a member of the British band The xx. His solo music is euphoric, emotional and made for the dancefloor. A set full of joy, colours and big moments.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (83, 'ScHoolboy Q', 'United States', 'ScHoolboy Q is a rapper from Los Angeles and part of the famous Top Dawg Entertainment crew. His music is hard-hitting and honest, with dark beats and an energetic flow. A strong hip-hop show with a lot of attitude.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (84, 'Magdalena Bay', 'United States', 'Magdalena Bay are a duo from Los Angeles making glossy, inventive synth-pop. Their songs and visuals feel like a strange and colourful dream. A concert that is both fun and slightly surreal.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (85, 'Saint Levant', 'Palestine', 'Saint Levant grew up between Jerusalem, Gaza and Amman and sings in Arabic, French and English. His music mixes pop, R&B and Arabic influences with a smooth, confident style. Romantic, stylish and full of pride.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (86, 'Snow Strippers', 'United States', 'Snow Strippers are a duo from Detroit making fast, distorted electronic party music. Their tracks are loud, glitchy and full of energy. Like a rave inside a video game.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (87, 'Fujii Kaze', 'Japan', 'Fujii Kaze is a Japanese singer, songwriter and pianist with a soulful voice. His music mixes J-pop, R&B and jazz, and he has fans all over the world. An elegant and uplifting concert.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (88, 'Artigeardit', 'Denmark', 'Artigeardit is a Danish rapper with a loyal fan base and honest lyrics. His songs deal with life, doubt and growing up, delivered over melodic beats. A concert where the whole crowd knows every word.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (89, 'Geordie Greep', 'United Kingdom', 'Geordie Greep was the frontman of the British band black midi. His solo music is wild, theatrical and full of jazz, rock and Latin influences. Unpredictable, virtuosic and very entertaining.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (90, 'Nala Sinephro', 'Belgium', 'Nala Sinephro is a composer and harpist who makes slow, ambient jazz. Her music is calm and meditative, built from soft harp, synths and saxophone. A peaceful moment to recharge.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (91, 'The Mary Wallopers', 'Ireland', 'The Mary Wallopers are an Irish folk band with punk energy and a big sense of humour. Their songs are perfect for singing, stomping and raising your cup. It feels like a party in an Irish pub.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (92, 'Thou', 'United States', 'Thou are a sludge metal band from Louisiana known for their slow, heavy and dense sound. Their music is dark and powerful, but also emotional and thoughtful. A concert that hits you right in the chest.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (93, 'Allie X', 'Canada', 'Allie X is a Canadian art-pop artist with a dark and mysterious style. Her songs mix catchy pop with synth-heavy production and strange, theatrical visuals. Glamorous, weird and very cool.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (94, 'Alice Longyu Gao', 'China', 'Alice Longyu Gao is a Chinese-born artist making chaotic, hyperpop-inspired music. Her shows are loud, colourful and completely unpredictable. A wild ride for fans of the unusual.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (95, 'Annahstasia', 'United States', 'Annahstasia is a folk singer from Los Angeles with a deep and striking voice. Her songs are calm, honest and full of feeling. A beautiful concert that makes time slow down.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (96, 'Witch Club Satan', 'Norway', 'Witch Club Satan are a Norwegian black metal trio with a feminist message. Their concerts are theatrical, angry and full of ritual-like moments. Dark, powerful and very memorable.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (97, 'Emma Sehested Høeg', 'Denmark', 'Emma Sehested Høeg is a Danish singer-songwriter writing poetic and intimate pop songs. Her lyrics are honest and thoughtful, and her voice is soft yet strong. A lovely concert for quiet moments.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (98, 'Florence Adooni', 'Ghana', 'Florence Adooni is a Ghanaian singer who brings traditional Frafra gospel and highlife into the modern age. Her music is joyful, colourful and full of rhythm. Impossible not to smile and dance.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (99, 'Katarina Barruk', 'Sweden', 'Katarina Barruk is a Sámi singer from Sweden who sings in Ume Sámi, a language spoken by very few people today. Her music combines traditional yoik with modern sounds. A beautiful and meaningful concert.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (100, 'Oxlade', 'Nigeria', 'Oxlade is a Nigerian Afrobeats singer with a smooth, melodic voice. His songs are romantic and catchy, perfect for a warm summer night. A feel-good concert full of rhythm.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (101, 'Samara Cyn', 'United States', 'Samara Cyn is a rising American rapper with a laid-back flow and sharp storytelling. Her lyrics are clever and personal, delivered with calm confidence. One of the new voices in hip-hop to keep an eye on.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (102, 'Jako Maron', 'France', 'Jako Maron is a producer from Réunion Island who turns traditional maloya music into electronic tracks. His sets are hypnotic, raw and full of rhythm. A unique sound you will not hear anywhere else.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (103, 'Lola Young', 'United Kingdom', 'Lola Young is a London singer-songwriter with a raw voice and brutally honest lyrics. Her songs about love, mistakes and mental health connect with people all over the world. Expect emotions and a loud singalong.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (104, 'Tyla', 'South Africa', 'Tyla is a South African pop star who brought amapiano to the global stage with her hit Water. She won a Grammy and is known for her smooth vocals and amazing dance moves. A sexy, joyful and energetic show.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (105, 'Nine Inch Nails', 'United States', 'Nine Inch Nails is Trent Reznor''s industrial rock project and one of the most important bands of the last 30 years. Their music is dark, aggressive and electronic, and their live shows are legendary. A powerful way to close the festival.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (106, 'Lucy Dacus', 'United States', 'Lucy Dacus is an indie singer-songwriter from Virginia and a member of the supergroup boygenius. Her songs are detailed, honest stories about love, friendship and memories. A warm and touching concert.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (107, 'ANOHNI and The Johnsons', 'United States', 'ANOHNI is one of the most unique voices in music, known for her soulful and emotional singing. With The Johnsons she performs songs about love, nature and the climate crisis. A deeply moving and powerful experience.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (108, 'Africa Express', 'United Kingdom', 'Africa Express is a collective started by Damon Albarn, bringing together musicians from Africa and the rest of the world. Every show is different, with surprise guests and spontaneous collaborations. A celebration of music without borders.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (109, 'A. G. Cook', 'United Kingdom', 'A. G. Cook is the founder of the PC Music label and a key figure in hyperpop. He has produced for Charli XCX and many others, making pop music sound futuristic. A colourful and experimental electronic show.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (110, 'Anoushka Shankar', 'United Kingdom', 'Anoushka Shankar is a sitar player and composer, and the daughter of the legendary Ravi Shankar. She mixes Indian classical music with modern and electronic sounds. A beautiful and spiritual concert.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (111, 'Ravyn Lenae', 'United States', 'Ravyn Lenae is an R&B singer from Chicago with a light and airy voice. Her songs are smooth, romantic and full of soul. A dreamy concert perfect for a summer evening.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (112, 'BigXthaPlug', 'United States', 'BigXthaPlug is a rapper from Dallas with a deep voice and heavy Texas beats. His music is hard-hitting and full of confidence. A strong hip-hop show with real Southern energy.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (113, 'FLO', 'United Kingdom', 'FLO are a British R&B girl group known for their tight harmonies and stylish look. Their music brings back the feeling of classic 2000s R&B with a modern twist. Smooth, fun and full of girl power.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (114, 'Lambrini Girls', 'United Kingdom', 'Lambrini Girls are a punk band from Brighton with loud guitars and a lot to say. Their songs are angry, funny and political. A sweaty and rebellious concert.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (115, 'yeule', 'Singapore', 'yeule is an artist from Singapore who makes glitchy, emotional art-pop. Their music mixes shoegaze guitars with electronic sounds and a dreamy, digital world. Beautiful, sad and strange at the same time.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (116, 'This Is Lorelei', 'United States', 'This Is Lorelei is the project of songwriter Nate Amos, who writes catchy and charming lo-fi pop songs. The music is simple but full of feeling and clever lyrics. A sweet and relaxed concert.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (117, 'Major League DJz', 'South Africa', 'Major League DJz are twin brothers from South Africa and leaders of the amapiano movement. Their DJ sets are full of deep bass, groovy rhythms and pure joy. Get ready to dance until your legs give up.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (118, 'Fabiana Palladino', 'United Kingdom', 'Fabiana Palladino is a London singer and producer making sleek, 80s-inspired R&B and pop. Her songs are smooth and elegant, with soft vocals and warm synths. A stylish and cool concert.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (119, 'Nadah El Shazly', 'Egypt', 'Nadah El Shazly is an artist from Cairo who reimagines Arabic music with experimental sounds. Her songs are haunting and unusual, mixing tradition with electronics. A fascinating musical journey.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (120, 'Lyra Pramuk', 'United States', 'Lyra Pramuk is a vocal artist who builds entire songs using only her own voice. With electronic effects she creates choirs, beats and soundscapes. A magical and unique performance.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (121, 'Jasmine.4.t', 'United Kingdom', 'Jasmine.4.t is a singer-songwriter from Manchester making tender, emotional indie rock. Her songs are honest and personal, often about identity and finding your people. A heartfelt and comforting concert.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (122, 'Vincent Neil Emerson', 'United States', 'Vincent Neil Emerson is a country singer-songwriter from Texas who keeps the classic tradition alive. His songs tell real stories about hard work, family and life on the road. Honest, simple and beautiful.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (123, 'Nana Benz du Togo', 'Togo', 'Nana Benz du Togo are a group of women from Togo who mix traditional vodou chants with electronic grooves. Their music is powerful, rhythmic and full of energy. A joyful and empowering performance.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (124, 'HiTech', 'United States', 'HiTech are a trio from Detroit who make fast, energetic ghettotech music. Their shows mix rap, electronic beats and nonstop party energy. Bring your dancing shoes.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (125, 'Debbie Clubs', 'Denmark', 'Debbie Clubs is a Danish DJ known for energetic club sets. The music jumps between genres but always keeps the dancefloor moving. A perfect way to keep the party going late into the night.');
INSERT INTO public.artists OVERRIDING SYSTEM VALUE VALUES (126, 'The Chisel', 'United Kingdom', 'The Chisel are a London punk band playing fast, furious street-punk anthems. Their songs are short, loud and full of working-class pride. Expect fists in the air and shouted choruses.');


--
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (1, 'Pop');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (2, 'Rock');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (3, 'Indie');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (4, 'Rap');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (5, 'R&B');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (6, 'Electronic');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (7, 'Metal');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (8, 'Punk');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (9, 'Folk');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (10, 'Jazz');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (11, 'Soul');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (12, 'Country');


--
-- Data for Name: artist_genre; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.artist_genre VALUES (1, 6);
INSERT INTO public.artist_genre VALUES (2, 3);
INSERT INTO public.artist_genre VALUES (2, 1);
INSERT INTO public.artist_genre VALUES (3, 8);
INSERT INTO public.artist_genre VALUES (3, 2);
INSERT INTO public.artist_genre VALUES (4, 6);
INSERT INTO public.artist_genre VALUES (5, 1);
INSERT INTO public.artist_genre VALUES (5, 8);
INSERT INTO public.artist_genre VALUES (6, 9);
INSERT INTO public.artist_genre VALUES (7, 4);
INSERT INTO public.artist_genre VALUES (8, 3);
INSERT INTO public.artist_genre VALUES (9, 3);
INSERT INTO public.artist_genre VALUES (9, 2);
INSERT INTO public.artist_genre VALUES (10, 6);
INSERT INTO public.artist_genre VALUES (10, 1);
INSERT INTO public.artist_genre VALUES (11, 8);
INSERT INTO public.artist_genre VALUES (12, 1);
INSERT INTO public.artist_genre VALUES (12, 5);
INSERT INTO public.artist_genre VALUES (13, 1);
INSERT INTO public.artist_genre VALUES (14, 9);
INSERT INTO public.artist_genre VALUES (14, 1);
INSERT INTO public.artist_genre VALUES (15, 6);
INSERT INTO public.artist_genre VALUES (15, 11);
INSERT INTO public.artist_genre VALUES (16, 8);
INSERT INTO public.artist_genre VALUES (17, 4);
INSERT INTO public.artist_genre VALUES (18, 3);
INSERT INTO public.artist_genre VALUES (18, 1);
INSERT INTO public.artist_genre VALUES (19, 3);
INSERT INTO public.artist_genre VALUES (19, 2);
INSERT INTO public.artist_genre VALUES (20, 2);
INSERT INTO public.artist_genre VALUES (20, 7);
INSERT INTO public.artist_genre VALUES (21, 1);
INSERT INTO public.artist_genre VALUES (22, 1);
INSERT INTO public.artist_genre VALUES (22, 6);
INSERT INTO public.artist_genre VALUES (23, 6);
INSERT INTO public.artist_genre VALUES (23, 1);
INSERT INTO public.artist_genre VALUES (24, 9);
INSERT INTO public.artist_genre VALUES (24, 1);
INSERT INTO public.artist_genre VALUES (25, 5);
INSERT INTO public.artist_genre VALUES (26, 4);
INSERT INTO public.artist_genre VALUES (27, 2);
INSERT INTO public.artist_genre VALUES (28, 3);
INSERT INTO public.artist_genre VALUES (28, 2);
INSERT INTO public.artist_genre VALUES (29, 10);
INSERT INTO public.artist_genre VALUES (29, 4);
INSERT INTO public.artist_genre VALUES (29, 11);
INSERT INTO public.artist_genre VALUES (30, 12);
INSERT INTO public.artist_genre VALUES (30, 4);
INSERT INTO public.artist_genre VALUES (31, 7);
INSERT INTO public.artist_genre VALUES (31, 2);
INSERT INTO public.artist_genre VALUES (32, 1);
INSERT INTO public.artist_genre VALUES (32, 6);
INSERT INTO public.artist_genre VALUES (33, 3);
INSERT INTO public.artist_genre VALUES (33, 2);
INSERT INTO public.artist_genre VALUES (34, 8);
INSERT INTO public.artist_genre VALUES (34, 2);
INSERT INTO public.artist_genre VALUES (35, 4);
INSERT INTO public.artist_genre VALUES (35, 2);
INSERT INTO public.artist_genre VALUES (35, 1);
INSERT INTO public.artist_genre VALUES (36, 1);
INSERT INTO public.artist_genre VALUES (36, 10);
INSERT INTO public.artist_genre VALUES (37, 4);
INSERT INTO public.artist_genre VALUES (38, 10);
INSERT INTO public.artist_genre VALUES (38, 4);
INSERT INTO public.artist_genre VALUES (39, 8);
INSERT INTO public.artist_genre VALUES (39, 6);
INSERT INTO public.artist_genre VALUES (40, 7);
INSERT INTO public.artist_genre VALUES (41, 9);
INSERT INTO public.artist_genre VALUES (41, 2);
INSERT INTO public.artist_genre VALUES (42, 2);
INSERT INTO public.artist_genre VALUES (43, 9);
INSERT INTO public.artist_genre VALUES (44, 6);
INSERT INTO public.artist_genre VALUES (44, 1);
INSERT INTO public.artist_genre VALUES (45, 9);
INSERT INTO public.artist_genre VALUES (45, 12);
INSERT INTO public.artist_genre VALUES (46, 4);
INSERT INTO public.artist_genre VALUES (47, 4);
INSERT INTO public.artist_genre VALUES (47, 6);
INSERT INTO public.artist_genre VALUES (48, 9);
INSERT INTO public.artist_genre VALUES (49, 2);
INSERT INTO public.artist_genre VALUES (50, 3);
INSERT INTO public.artist_genre VALUES (50, 9);
INSERT INTO public.artist_genre VALUES (51, 1);
INSERT INTO public.artist_genre VALUES (51, 5);
INSERT INTO public.artist_genre VALUES (52, 4);
INSERT INTO public.artist_genre VALUES (53, 3);
INSERT INTO public.artist_genre VALUES (53, 2);
INSERT INTO public.artist_genre VALUES (54, 7);
INSERT INTO public.artist_genre VALUES (55, 9);
INSERT INTO public.artist_genre VALUES (56, 3);
INSERT INTO public.artist_genre VALUES (56, 1);
INSERT INTO public.artist_genre VALUES (57, 6);
INSERT INTO public.artist_genre VALUES (58, 11);
INSERT INTO public.artist_genre VALUES (59, 7);
INSERT INTO public.artist_genre VALUES (60, 4);
INSERT INTO public.artist_genre VALUES (60, 9);
INSERT INTO public.artist_genre VALUES (61, 9);
INSERT INTO public.artist_genre VALUES (62, 4);
INSERT INTO public.artist_genre VALUES (63, 10);
INSERT INTO public.artist_genre VALUES (64, 6);
INSERT INTO public.artist_genre VALUES (65, 2);
INSERT INTO public.artist_genre VALUES (66, 1);
INSERT INTO public.artist_genre VALUES (66, 9);
INSERT INTO public.artist_genre VALUES (67, 6);
INSERT INTO public.artist_genre VALUES (68, 6);
INSERT INTO public.artist_genre VALUES (69, 6);
INSERT INTO public.artist_genre VALUES (69, 9);
INSERT INTO public.artist_genre VALUES (70, 3);
INSERT INTO public.artist_genre VALUES (71, 6);
INSERT INTO public.artist_genre VALUES (72, 6);
INSERT INTO public.artist_genre VALUES (73, 5);
INSERT INTO public.artist_genre VALUES (73, 1);
INSERT INTO public.artist_genre VALUES (74, 12);
INSERT INTO public.artist_genre VALUES (74, 1);
INSERT INTO public.artist_genre VALUES (75, 4);
INSERT INTO public.artist_genre VALUES (75, 6);
INSERT INTO public.artist_genre VALUES (76, 1);
INSERT INTO public.artist_genre VALUES (76, 6);
INSERT INTO public.artist_genre VALUES (77, 1);
INSERT INTO public.artist_genre VALUES (77, 6);
INSERT INTO public.artist_genre VALUES (78, 4);
INSERT INTO public.artist_genre VALUES (79, 1);
INSERT INTO public.artist_genre VALUES (79, 2);
INSERT INTO public.artist_genre VALUES (80, 7);
INSERT INTO public.artist_genre VALUES (80, 6);
INSERT INTO public.artist_genre VALUES (81, 7);
INSERT INTO public.artist_genre VALUES (81, 9);
INSERT INTO public.artist_genre VALUES (82, 6);
INSERT INTO public.artist_genre VALUES (83, 4);
INSERT INTO public.artist_genre VALUES (84, 1);
INSERT INTO public.artist_genre VALUES (84, 6);
INSERT INTO public.artist_genre VALUES (85, 1);
INSERT INTO public.artist_genre VALUES (85, 5);
INSERT INTO public.artist_genre VALUES (85, 9);
INSERT INTO public.artist_genre VALUES (86, 6);
INSERT INTO public.artist_genre VALUES (86, 1);
INSERT INTO public.artist_genre VALUES (87, 1);
INSERT INTO public.artist_genre VALUES (87, 5);
INSERT INTO public.artist_genre VALUES (88, 4);
INSERT INTO public.artist_genre VALUES (89, 2);
INSERT INTO public.artist_genre VALUES (90, 10);
INSERT INTO public.artist_genre VALUES (90, 6);
INSERT INTO public.artist_genre VALUES (91, 9);
INSERT INTO public.artist_genre VALUES (91, 8);
INSERT INTO public.artist_genre VALUES (92, 7);
INSERT INTO public.artist_genre VALUES (93, 1);
INSERT INTO public.artist_genre VALUES (93, 6);
INSERT INTO public.artist_genre VALUES (94, 1);
INSERT INTO public.artist_genre VALUES (95, 9);
INSERT INTO public.artist_genre VALUES (96, 7);
INSERT INTO public.artist_genre VALUES (96, 8);
INSERT INTO public.artist_genre VALUES (97, 1);
INSERT INTO public.artist_genre VALUES (98, 1);
INSERT INTO public.artist_genre VALUES (98, 9);
INSERT INTO public.artist_genre VALUES (99, 9);
INSERT INTO public.artist_genre VALUES (100, 1);
INSERT INTO public.artist_genre VALUES (100, 5);
INSERT INTO public.artist_genre VALUES (101, 4);
INSERT INTO public.artist_genre VALUES (102, 6);
INSERT INTO public.artist_genre VALUES (102, 9);
INSERT INTO public.artist_genre VALUES (103, 1);
INSERT INTO public.artist_genre VALUES (104, 1);
INSERT INTO public.artist_genre VALUES (104, 6);
INSERT INTO public.artist_genre VALUES (104, 5);
INSERT INTO public.artist_genre VALUES (105, 2);
INSERT INTO public.artist_genre VALUES (105, 6);
INSERT INTO public.artist_genre VALUES (106, 3);
INSERT INTO public.artist_genre VALUES (107, 11);
INSERT INTO public.artist_genre VALUES (108, 9);
INSERT INTO public.artist_genre VALUES (108, 1);
INSERT INTO public.artist_genre VALUES (109, 1);
INSERT INTO public.artist_genre VALUES (109, 6);
INSERT INTO public.artist_genre VALUES (110, 9);
INSERT INTO public.artist_genre VALUES (111, 5);
INSERT INTO public.artist_genre VALUES (111, 11);
INSERT INTO public.artist_genre VALUES (112, 4);
INSERT INTO public.artist_genre VALUES (113, 5);
INSERT INTO public.artist_genre VALUES (113, 1);
INSERT INTO public.artist_genre VALUES (114, 8);
INSERT INTO public.artist_genre VALUES (115, 1);
INSERT INTO public.artist_genre VALUES (115, 3);
INSERT INTO public.artist_genre VALUES (115, 6);
INSERT INTO public.artist_genre VALUES (116, 3);
INSERT INTO public.artist_genre VALUES (116, 1);
INSERT INTO public.artist_genre VALUES (117, 6);
INSERT INTO public.artist_genre VALUES (118, 5);
INSERT INTO public.artist_genre VALUES (118, 1);
INSERT INTO public.artist_genre VALUES (119, 9);
INSERT INTO public.artist_genre VALUES (120, 6);
INSERT INTO public.artist_genre VALUES (121, 3);
INSERT INTO public.artist_genre VALUES (121, 2);
INSERT INTO public.artist_genre VALUES (122, 12);
INSERT INTO public.artist_genre VALUES (122, 9);
INSERT INTO public.artist_genre VALUES (123, 9);
INSERT INTO public.artist_genre VALUES (123, 6);
INSERT INTO public.artist_genre VALUES (124, 6);
INSERT INTO public.artist_genre VALUES (124, 4);
INSERT INTO public.artist_genre VALUES (125, 6);
INSERT INTO public.artist_genre VALUES (126, 8);


--
-- TOC entry 3869 (class 0 OID 41372)
-- Dependencies: 221
-- Data for Name: concerts; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (1, 1, 8, '2025-06-29 12:00:00', '2025-06-29 12:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (2, 2, 8, '2025-06-29 13:15:00', '2025-06-29 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (3, 3, 8, '2025-06-29 14:30:00', '2025-06-29 15:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (4, 4, 8, '2025-06-29 15:45:00', '2025-06-29 16:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (5, 5, 8, '2025-06-29 17:00:00', '2025-06-29 17:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (6, 6, 8, '2025-06-29 18:15:00', '2025-06-29 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (7, 7, 8, '2025-06-29 19:30:00', '2025-06-29 20:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (8, 8, 8, '2025-06-29 20:45:00', '2025-06-29 21:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (9, 9, 8, '2025-06-29 22:00:00', '2025-06-29 22:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (10, 10, 8, '2025-06-29 23:15:00', '2025-06-30 00:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (11, 11, 8, '2025-06-30 12:00:00', '2025-06-30 12:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (12, 12, 8, '2025-06-30 13:15:00', '2025-06-30 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (13, 13, 8, '2025-06-30 14:30:00', '2025-06-30 15:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (14, 14, 8, '2025-06-30 15:45:00', '2025-06-30 16:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (15, 15, 8, '2025-06-30 17:00:00', '2025-06-30 17:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (16, 16, 8, '2025-06-30 18:15:00', '2025-06-30 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (17, 17, 8, '2025-06-30 19:30:00', '2025-06-30 20:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (18, 18, 8, '2025-06-30 20:45:00', '2025-06-30 21:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (19, 19, 8, '2025-06-30 22:00:00', '2025-06-30 22:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (20, 20, 8, '2025-07-01 12:00:00', '2025-07-01 12:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (21, 21, 8, '2025-07-01 13:15:00', '2025-07-01 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (22, 22, 8, '2025-07-01 14:30:00', '2025-07-01 15:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (23, 23, 8, '2025-07-01 15:45:00', '2025-07-01 16:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (24, 24, 8, '2025-07-01 17:00:00', '2025-07-01 17:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (25, 25, 8, '2025-07-01 18:15:00', '2025-07-01 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (26, 26, 8, '2025-07-01 19:30:00', '2025-07-01 20:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (27, 27, 8, '2025-07-01 20:45:00', '2025-07-01 21:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (28, 28, 8, '2025-07-01 22:00:00', '2025-07-01 22:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (29, 29, 8, '2025-07-01 23:15:00', '2025-07-02 00:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (30, 30, 1, '2025-07-02 18:00:00', '2025-07-02 19:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (31, 31, 1, '2025-07-02 21:00:00', '2025-07-02 22:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (32, 32, 1, '2025-07-03 00:00:00', '2025-07-03 01:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (33, 33, 2, '2025-07-02 14:30:00', '2025-07-02 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (34, 34, 2, '2025-07-02 17:00:00', '2025-07-02 18:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (35, 35, 2, '2025-07-02 19:30:00', '2025-07-02 20:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (36, 36, 3, '2025-07-02 14:00:00', '2025-07-02 15:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (37, 37, 3, '2025-07-02 16:00:00', '2025-07-02 17:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (38, 38, 3, '2025-07-02 18:00:00', '2025-07-02 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (39, 39, 4, '2025-07-02 13:30:00', '2025-07-02 14:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (40, 40, 4, '2025-07-02 15:30:00', '2025-07-02 16:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (41, 41, 4, '2025-07-02 17:30:00', '2025-07-02 18:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (42, 42, 5, '2025-07-02 13:00:00', '2025-07-02 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (43, 43, 5, '2025-07-02 14:45:00', '2025-07-02 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (44, 44, 5, '2025-07-02 16:30:00', '2025-07-02 17:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (45, 45, 5, '2025-07-02 18:15:00', '2025-07-02 19:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (46, 63, 5, '2025-07-02 20:00:00', '2025-07-02 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (47, 46, 6, '2025-07-02 13:00:00', '2025-07-02 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (48, 47, 6, '2025-07-02 14:45:00', '2025-07-02 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (49, 48, 6, '2025-07-02 16:30:00', '2025-07-02 17:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (50, 72, 6, '2025-07-02 18:15:00', '2025-07-02 19:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (51, 49, 7, '2025-07-02 14:00:00', '2025-07-02 15:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (52, 8, 7, '2025-07-02 16:00:00', '2025-07-02 17:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (53, 69, 7, '2025-07-02 18:00:00', '2025-07-02 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (54, 50, 1, '2025-07-03 18:00:00', '2025-07-03 19:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (55, 51, 1, '2025-07-03 21:00:00', '2025-07-03 22:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (56, 52, 1, '2025-07-04 00:00:00', '2025-07-04 01:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (57, 53, 2, '2025-07-03 14:30:00', '2025-07-03 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (58, 54, 2, '2025-07-03 17:00:00', '2025-07-03 18:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (59, 55, 2, '2025-07-03 19:30:00', '2025-07-03 20:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (60, 56, 3, '2025-07-03 14:00:00', '2025-07-03 15:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (61, 57, 3, '2025-07-03 16:00:00', '2025-07-03 17:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (62, 58, 3, '2025-07-03 18:00:00', '2025-07-03 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (63, 59, 4, '2025-07-03 13:30:00', '2025-07-03 14:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (64, 60, 4, '2025-07-03 15:30:00', '2025-07-03 16:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (65, 61, 4, '2025-07-03 17:30:00', '2025-07-03 18:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (66, 62, 4, '2025-07-03 19:30:00', '2025-07-03 20:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (67, 63, 5, '2025-07-03 13:00:00', '2025-07-03 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (68, 64, 5, '2025-07-03 14:45:00', '2025-07-03 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (69, 65, 5, '2025-07-03 16:30:00', '2025-07-03 17:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (70, 66, 5, '2025-07-03 18:15:00', '2025-07-03 19:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (71, 67, 6, '2025-07-03 13:00:00', '2025-07-03 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (72, 68, 6, '2025-07-03 14:45:00', '2025-07-03 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (73, 69, 6, '2025-07-03 16:30:00', '2025-07-03 17:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (74, 70, 6, '2025-07-03 18:15:00', '2025-07-03 19:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (75, 125, 6, '2025-07-03 20:00:00', '2025-07-03 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (76, 71, 7, '2025-07-03 14:00:00', '2025-07-03 15:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (77, 72, 7, '2025-07-03 16:00:00', '2025-07-03 17:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (78, 73, 7, '2025-07-03 18:00:00', '2025-07-03 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (79, 74, 7, '2025-07-03 20:00:00', '2025-07-03 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (80, 75, 7, '2025-07-03 22:00:00', '2025-07-03 23:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (81, 76, 7, '2025-07-04 00:00:00', '2025-07-04 01:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (82, 77, 1, '2025-07-04 18:00:00', '2025-07-04 19:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (83, 78, 1, '2025-07-04 21:00:00', '2025-07-04 22:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (84, 79, 1, '2025-07-05 00:00:00', '2025-07-05 01:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (85, 80, 2, '2025-07-04 14:30:00', '2025-07-04 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (86, 81, 2, '2025-07-04 17:00:00', '2025-07-04 18:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (87, 82, 2, '2025-07-04 19:30:00', '2025-07-04 20:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (88, 83, 2, '2025-07-04 22:00:00', '2025-07-04 23:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (89, 84, 3, '2025-07-04 14:00:00', '2025-07-04 15:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (90, 85, 3, '2025-07-04 16:00:00', '2025-07-04 17:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (91, 86, 3, '2025-07-04 18:00:00', '2025-07-04 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (92, 87, 3, '2025-07-04 20:00:00', '2025-07-04 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (93, 88, 4, '2025-07-04 13:30:00', '2025-07-04 14:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (94, 89, 4, '2025-07-04 15:30:00', '2025-07-04 16:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (95, 90, 4, '2025-07-04 17:30:00', '2025-07-04 18:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (96, 91, 4, '2025-07-04 19:30:00', '2025-07-04 20:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (97, 92, 5, '2025-07-04 13:00:00', '2025-07-04 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (98, 93, 5, '2025-07-04 14:45:00', '2025-07-04 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (99, 94, 5, '2025-07-04 16:30:00', '2025-07-04 17:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (100, 95, 5, '2025-07-04 18:15:00', '2025-07-04 19:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (101, 96, 5, '2025-07-04 20:00:00', '2025-07-04 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (102, 108, 5, '2025-07-04 21:45:00', '2025-07-04 22:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (103, 97, 6, '2025-07-04 13:00:00', '2025-07-04 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (104, 98, 6, '2025-07-04 14:45:00', '2025-07-04 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (105, 99, 6, '2025-07-04 16:30:00', '2025-07-04 17:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (106, 56, 6, '2025-07-04 18:15:00', '2025-07-04 19:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (107, 63, 6, '2025-07-04 20:00:00', '2025-07-04 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (108, 100, 7, '2025-07-04 14:00:00', '2025-07-04 15:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (109, 101, 7, '2025-07-04 16:00:00', '2025-07-04 17:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (110, 102, 7, '2025-07-04 18:00:00', '2025-07-04 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (111, 41, 7, '2025-07-04 20:00:00', '2025-07-04 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (112, 75, 7, '2025-07-04 22:00:00', '2025-07-04 23:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (113, 103, 1, '2025-07-05 18:00:00', '2025-07-05 19:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (114, 104, 1, '2025-07-05 21:00:00', '2025-07-05 22:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (115, 105, 1, '2025-07-06 00:00:00', '2025-07-06 01:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (116, 106, 2, '2025-07-05 14:30:00', '2025-07-05 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (117, 107, 2, '2025-07-05 17:00:00', '2025-07-05 18:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (118, 108, 2, '2025-07-05 19:30:00', '2025-07-05 20:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (119, 109, 2, '2025-07-05 22:00:00', '2025-07-05 23:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (120, 110, 3, '2025-07-05 14:00:00', '2025-07-05 15:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (121, 111, 3, '2025-07-05 16:00:00', '2025-07-05 17:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (122, 112, 3, '2025-07-05 18:00:00', '2025-07-05 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (123, 113, 3, '2025-07-05 20:00:00', '2025-07-05 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (124, 114, 4, '2025-07-05 13:30:00', '2025-07-05 14:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (125, 115, 4, '2025-07-05 15:30:00', '2025-07-05 16:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (126, 116, 4, '2025-07-05 17:30:00', '2025-07-05 18:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (127, 117, 4, '2025-07-05 19:30:00', '2025-07-05 20:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (128, 118, 5, '2025-07-05 13:00:00', '2025-07-05 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (129, 119, 5, '2025-07-05 14:45:00', '2025-07-05 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (130, 120, 5, '2025-07-05 16:30:00', '2025-07-05 17:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (131, 121, 5, '2025-07-05 18:15:00', '2025-07-05 19:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (132, 122, 5, '2025-07-05 20:00:00', '2025-07-05 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (133, 82, 5, '2025-07-05 21:45:00', '2025-07-05 22:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (134, 123, 6, '2025-07-05 13:00:00', '2025-07-05 14:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (135, 124, 6, '2025-07-05 14:45:00', '2025-07-05 15:45:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (136, 125, 6, '2025-07-05 16:30:00', '2025-07-05 17:30:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (137, 62, 6, '2025-07-05 18:15:00', '2025-07-05 19:15:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (138, 126, 7, '2025-07-05 14:00:00', '2025-07-05 15:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (139, 76, 7, '2025-07-05 16:00:00', '2025-07-05 17:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (140, 64, 7, '2025-07-05 18:00:00', '2025-07-05 19:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (141, 69, 7, '2025-07-05 20:00:00', '2025-07-05 21:00:00');
INSERT INTO public.concerts OVERRIDING SYSTEM VALUE VALUES (142, 75, 7, '2025-07-05 22:00:00', '2025-07-05 23:00:00');


--
-- TOC entry 3871 (class 0 OID 41380)
-- Dependencies: 223
-- Data for Name: guests; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (1, 'August', 'Hansen', 'august.hansen42@hotmail.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (2, 'Freja', 'Kristensen', 'fkristensen87@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (3, 'Isabella', 'Nielsen', 'isabella.nielsen@yahoo.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (4, 'Liam', 'Dahl', 'liam.dahl@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (5, 'Emil', 'Mortensen', 'emilmortensen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (6, 'Caroline', 'Lindqvist', 'caroline.lindqvist@outlook.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (7, 'Felix', 'Jensen', 'felixjensen@hotmail.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (8, 'Mikkel', 'Hansen', 'mikkel.hansen@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (9, 'Agnes', 'Johansen', 'agnes.johansen@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (10, 'Magnus', 'Larsen', 'magnuslarsen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (11, 'Emil', 'Taylor', 'etaylor89@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (12, 'Caroline', 'Berg', 'cberg94@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (13, 'Josefine', 'Rasmussen', 'josefine.rasmussen@yahoo.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (14, 'Emil', 'Eriksson', 'emileriksson@outlook.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (15, 'Freja', 'Pedersen', 'freja.pedersen@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (16, 'Frederik', 'Larsen', 'frederiklarsen@live.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (17, 'Felix', 'Thomsen', 'felix.thomsen88@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (18, 'William', 'Hansen', 'whansen99@live.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (19, 'Agnes', 'Madsen', 'agnesmadsen@outlook.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (20, 'Clara', 'Johansen', 'clara.johansen@yahoo.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (21, 'Elias', 'Jensen', 'elias.jensen39@outlook.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (22, 'Alma', 'Eriksson', 'alma_eriksson@yahoo.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (23, 'Anton', 'Berg', 'aberg88@live.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (24, 'August', 'Andersen', 'augustandersen@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (25, 'Maja', 'Kristensen', 'maja.kristensen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (26, 'Emma', 'Andersen', 'emma_andersen@outlook.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (27, 'Anton', 'Møller', 'amoeller96@live.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (28, 'Isabella', 'Christiansen', 'isabella.christiansen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (29, 'Astrid', 'Thomsen', 'astrid.thomsen12@hotmail.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (30, 'Laura', 'Johnson', 'laura.johnson@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (31, 'Anton', 'Smith', 'asmith94@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (32, 'Alexander', 'Pedersen', 'alexander.pedersen58@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (33, 'Josefine', 'Andersen', 'josefine.andersen45@outlook.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (34, 'Laura', 'Mortensen', 'laura.mortensen@live.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (35, 'Malthe', 'Lindqvist', 'malthe_lindqvist@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (36, 'Carl', 'Andersen', 'carl.andersen95@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (37, 'William', 'Brown', 'williambrown@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (38, 'Alma', 'Rasmussen', 'alma_rasmussen@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (39, 'Ida', 'Rasmussen', 'ida_rasmussen@hotmail.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (40, 'Malthe', 'Hansen', 'malthe.hansen54@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (41, 'Mikkel', 'Eriksson', 'mikkeleriksson@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (42, 'Jonas', 'Wilson', 'jonas.wilson@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (43, 'Emma', 'Nielsen', 'emma_nielsen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (44, 'Clara', 'Kristensen', 'clara.kristensen1@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (45, 'Felix', 'Christiansen', 'fchristiansen04@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (46, 'Sofia', 'Kristensen', 'skristensen01@hotmail.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (47, 'Josefine', 'Petersen', 'josefine.petersen87@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (48, 'August', 'Jørgensen', 'august.joergensen88@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (49, 'Alexander', 'Thomsen', 'alexander.thomsen@live.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (50, 'Mathilde', 'Johnson', 'mathilde.johnson@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (51, 'August', 'Eriksson', 'august.eriksson9@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (52, 'Emma', 'Pedersen', 'epedersen95@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (53, 'Magnus', 'Nielsen', 'mnielsen85@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (54, 'Alexander', 'Andersen', 'alexander_andersen@yahoo.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (55, 'Jonas', 'Holm', 'jonasholm@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (56, 'Jonas', 'Brown', 'jonas_brown@outlook.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (57, 'Felix', 'Nielsen', 'felix.nielsen78@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (58, 'Clara', 'Madsen', 'clara.madsen15@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (59, 'Sofia', 'Madsen', 'sofia.madsen@gmail.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (60, 'Julie', 'Holm', 'julie_holm@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (61, 'Julie', 'Pedersen', 'jpedersen90@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (62, 'Isabella', 'Smith', 'isabella_smith@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (63, 'August', 'Poulsen', 'august.poulsen@outlook.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (64, 'Anton', 'Dahl', 'anton.dahl@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (65, 'August', 'Taylor', 'august_taylor@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (66, 'Oscar', 'Rasmussen', 'orasmussen92@yahoo.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (67, 'Ella', 'Holm', 'ellaholm@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (68, 'Jonas', 'Andersen', 'jonasandersen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (69, 'Emma', 'Larsen', 'emmalarsen@yahoo.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (70, 'Sofia', 'Sørensen', 'sofia.soerensen@hotmail.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (71, 'Nora', 'Andersen', 'nora_andersen@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (72, 'Carl', 'Rasmussen', 'carl_rasmussen@live.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (73, 'Caroline', 'Hansen', 'caroline_hansen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (74, 'Frederik', 'Christensen', 'frederikchristensen@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (75, 'Victor', 'Mortensen', 'victormortensen@live.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (76, 'Laura', 'Larsen', 'laura.larsen@live.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (77, 'Maja', 'Smith', 'maja.smith@outlook.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (78, 'Frederik', 'Olsen', 'frederik.olsen85@outlook.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (79, 'Victor', 'Hansen', 'victor.hansen92@gmail.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (80, 'Maja', 'Mortensen', 'maja_mortensen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (81, 'Liam', 'Johnson', 'liam.johnson93@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (82, 'Elias', 'Johnson', 'eliasjohnson@gmail.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (83, 'Lucas', 'Petersen', 'lucaspetersen@yahoo.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (84, 'Signe', 'Hansen', 'signehansen@yahoo.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (85, 'Elias', 'Brown', 'elias_brown@gmail.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (86, 'Oliver', 'Mortensen', 'olivermortensen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (87, 'August', 'Christiansen', 'august.christiansen@yahoo.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (88, 'Anna', 'Johnson', 'anna.johnson96@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (89, 'Laura', 'Petersen', 'laura.petersen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (90, 'Olivia', 'Holm', 'oholm94@gmail.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (91, 'Julie', 'Mortensen', 'julie_mortensen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (92, 'Mikkel', 'Christiansen', 'mikkelchristiansen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (93, 'William', 'Mortensen', 'william.mortensen95@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (94, 'Anton', 'Christensen', 'anton.christensen75@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (95, 'Lucas', 'Eriksson', 'leriksson89@gmail.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (96, 'Elias', 'Dahl', 'elias.dahl@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (97, 'Sebastian', 'Pedersen', 'spedersen90@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (98, 'Alexander', 'Hansen', 'alexanderhansen@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (99, 'Signe', 'Eriksson', 'seriksson88@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (100, 'Mikkel', 'Holm', 'mholm01@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (101, 'Victor', 'Møller', 'vmoeller88@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (102, 'Magnus', 'Olsen', 'magnus_olsen@hotmail.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (103, 'Malthe', 'Holm', 'mholm88@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (104, 'Anna', 'Eriksson', 'anna.eriksson@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (105, 'Noah', 'Madsen', 'nmadsen04@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (106, 'Felix', 'Jørgensen', 'felix_joergensen@live.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (107, 'Ida', 'Eriksson', 'ida.eriksson66@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (108, 'Agnes', 'Petersen', 'agnes_petersen@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (109, 'Emma', 'Dahl', 'emmadahl@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (110, 'Agnes', 'Taylor', 'agnes.taylor16@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (111, 'Frederik', 'Jørgensen', 'frederik.joergensen10@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (112, 'Ella', 'Sørensen', 'ella.soerensen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (113, 'Sebastian', 'Sørensen', 'sebastian_soerensen@gmail.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (114, 'Emil', 'Dahl', 'emil.dahl33@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (115, 'Malthe', 'Olsen', 'malthe.olsen96@live.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (116, 'Nora', 'Jørgensen', 'norajoergensen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (117, 'Jonas', 'Nielsen', 'jonas.nielsen56@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (118, 'Julie', 'Taylor', 'julie_taylor@outlook.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (119, 'Julie', 'Olsen', 'julie.olsen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (120, 'Carl', 'Møller', 'carl.moeller71@hotmail.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (121, 'Malthe', 'Eriksson', 'malthe_eriksson@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (122, 'Alexander', 'Smith', 'alexander.smith95@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (123, 'Isabella', 'Rasmussen', 'isabella.rasmussen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (124, 'Olivia', 'Johansen', 'olivia.johansen@outlook.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (125, 'Alexander', 'Mortensen', 'alexandermortensen@outlook.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (126, 'Emil', 'Sørensen', 'emil.soerensen55@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (127, 'Freja', 'Møller', 'fmoeller01@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (128, 'Sofia', 'Holm', 'sofia.holm@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (129, 'Anton', 'Jensen', 'anton.jensen8@hotmail.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (130, 'Alexander', 'Rasmussen', 'alexander.rasmussen@outlook.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (131, 'August', 'Sørensen', 'asoerensen87@outlook.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (132, 'Liam', 'Møller', 'liam_moeller@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (133, 'Olivia', 'Brown', 'olivia.brown@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (134, 'Olivia', 'Møller', 'olivia_moeller@yahoo.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (135, 'Malthe', 'Kristensen', 'mkristensen86@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (136, 'Ella', 'Hansen', 'ellahansen@outlook.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (137, 'Nora', 'Hansen', 'norahansen@outlook.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (138, 'Maja', 'Olsen', 'molsen94@outlook.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (139, 'Magnus', 'Brown', 'magnus.brown27@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (140, 'Jonas', 'Olsen', 'jonas_olsen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (141, 'Noah', 'Thomsen', 'noah.thomsen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (142, 'Signe', 'Larsen', 'slarsen01@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (143, 'Elias', 'Christensen', 'eliaschristensen@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (144, 'Emil', 'Petersen', 'emil.petersen14@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (145, 'Signe', 'Pedersen', 'signe.pedersen64@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (146, 'Clara', 'Nielsen', 'claranielsen@outlook.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (147, 'Ella', 'Wilson', 'ellawilson@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (148, 'Carl', 'Madsen', 'carlmadsen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (149, 'Frederik', 'Kristensen', 'frederik_kristensen@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (150, 'Elias', 'Smith', 'elias.smith@hotmail.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (151, 'Olivia', 'Mortensen', 'olivia_mortensen@yahoo.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (152, 'Felix', 'Hansen', 'felix.hansen@live.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (153, 'Sebastian', 'Madsen', 'sebastian_madsen@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (154, 'Laura', 'Christensen', 'laura_christensen@outlook.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (155, 'Astrid', 'Andersen', 'astridandersen@hotmail.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (156, 'Lucas', 'Lindqvist', 'lucas_lindqvist@gmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (157, 'Noah', 'Johnson', 'noah.johnson1@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (158, 'Victor', 'Christiansen', 'vchristiansen93@hotmail.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (159, 'Anton', 'Thomsen', 'athomsen92@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (160, 'Signe', 'Poulsen', 'signe_poulsen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (161, 'Caroline', 'Madsen', 'caroline.madsen12@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (162, 'Emil', 'Brown', 'emil.brown@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (163, 'Caroline', 'Jensen', 'carolinejensen@hotmail.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (164, 'Malthe', 'Nielsen', 'malthenielsen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (165, 'William', 'Jensen', 'william.jensen92@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (166, 'Felix', 'Madsen', 'felixmadsen@outlook.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (167, 'Oliver', 'Andersen', 'oliverandersen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (168, 'Malthe', 'Christensen', 'malthe.christensen92@hotmail.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (169, 'Anna', 'Sørensen', 'annasoerensen@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (170, 'Oscar', 'Wilson', 'owilson01@outlook.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (171, 'Felix', 'Wilson', 'felixwilson@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (172, 'Sofia', 'Berg', 'sofiaberg@hotmail.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (173, 'Caroline', 'Holm', 'caroline.holm47@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (174, 'Magnus', 'Dahl', 'magnus.dahl@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (175, 'Ida', 'Andersen', 'iandersen05@hotmail.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (176, 'Ella', 'Jørgensen', 'ella_joergensen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (177, 'Magnus', 'Lindqvist', 'mlindqvist87@yahoo.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (178, 'Julie', 'Jørgensen', 'julie.joergensen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (179, 'Emil', 'Hansen', 'emil_hansen@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (180, 'Victor', 'Jørgensen', 'victorjoergensen@hotmail.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (181, 'Oscar', 'Olsen', 'oscarolsen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (182, 'Anton', 'Petersen', 'anton.petersen84@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (183, 'Alexander', 'Kristensen', 'alexander.kristensen49@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (184, 'Liam', 'Pedersen', 'lpedersen86@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (185, 'Alma', 'Christiansen', 'alma.christiansen@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (186, 'Alma', 'Petersen', 'alma_petersen@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (187, 'Sebastian', 'Olsen', 'solsen94@yahoo.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (188, 'Sofia', 'Mortensen', 'sofia.mortensen18@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (189, 'Ida', 'Jensen', 'ida.jensen@hotmail.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (190, 'August', 'Møller', 'august_moeller@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (191, 'Astrid', 'Jørgensen', 'astrid.joergensen67@live.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (192, 'Sebastian', 'Christiansen', 'schristiansen88@gmail.com', 4);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (193, 'Olivia', 'Andersen', 'olivia.andersen40@hotmail.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (194, 'Oscar', 'Dahl', 'oscar.dahl@outlook.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (195, 'Elias', 'Lindqvist', 'elias_lindqvist@live.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (196, 'Julie', 'Berg', 'julie.berg@yahoo.com', 3);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (197, 'Julie', 'Thomsen', 'jthomsen89@outlook.com', 2);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (198, 'Clara', 'Pedersen', 'cpedersen89@outlook.com', 1);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (199, 'Clara', 'Eriksson', 'clara_eriksson@hotmail.com', 5);
INSERT INTO public.guests OVERRIDING SYSTEM VALUE VALUES (200, 'Maja', 'Larsen', 'majalarsen@live.com', 4);


--
-- TOC entry 3873 (class 0 OID 41388)
-- Dependencies: 225
-- Data for Name: program; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.program VALUES (1, 1);
INSERT INTO public.program VALUES (1, 96);
INSERT INTO public.program VALUES (1, 136);
INSERT INTO public.program VALUES (2, 31);
INSERT INTO public.program VALUES (2, 55);
INSERT INTO public.program VALUES (3, 7);
INSERT INTO public.program VALUES (3, 49);
INSERT INTO public.program VALUES (3, 59);
INSERT INTO public.program VALUES (4, 51);
INSERT INTO public.program VALUES (4, 140);
INSERT INTO public.program VALUES (5, 23);
INSERT INTO public.program VALUES (5, 95);
INSERT INTO public.program VALUES (5, 142);
INSERT INTO public.program VALUES (6, 115);
INSERT INTO public.program VALUES (6, 117);
INSERT INTO public.program VALUES (6, 136);
INSERT INTO public.program VALUES (6, 137);
INSERT INTO public.program VALUES (7, 59);
INSERT INTO public.program VALUES (7, 80);
INSERT INTO public.program VALUES (7, 136);
INSERT INTO public.program VALUES (7, 140);
INSERT INTO public.program VALUES (8, 1);
INSERT INTO public.program VALUES (8, 38);
INSERT INTO public.program VALUES (8, 71);
INSERT INTO public.program VALUES (8, 140);
INSERT INTO public.program VALUES (9, 7);
INSERT INTO public.program VALUES (9, 64);
INSERT INTO public.program VALUES (9, 79);
INSERT INTO public.program VALUES (9, 88);
INSERT INTO public.program VALUES (9, 99);
INSERT INTO public.program VALUES (9, 132);
INSERT INTO public.program VALUES (10, 3);
INSERT INTO public.program VALUES (10, 25);
INSERT INTO public.program VALUES (10, 39);
INSERT INTO public.program VALUES (10, 67);
INSERT INTO public.program VALUES (10, 131);
INSERT INTO public.program VALUES (11, 39);
INSERT INTO public.program VALUES (11, 82);
INSERT INTO public.program VALUES (11, 94);
INSERT INTO public.program VALUES (12, 3);
INSERT INTO public.program VALUES (12, 40);
INSERT INTO public.program VALUES (12, 59);
INSERT INTO public.program VALUES (12, 62);
INSERT INTO public.program VALUES (12, 81);
INSERT INTO public.program VALUES (12, 108);
INSERT INTO public.program VALUES (13, 107);
INSERT INTO public.program VALUES (13, 110);
INSERT INTO public.program VALUES (13, 117);
INSERT INTO public.program VALUES (13, 130);
INSERT INTO public.program VALUES (14, 30);
INSERT INTO public.program VALUES (14, 38);
INSERT INTO public.program VALUES (14, 60);
INSERT INTO public.program VALUES (14, 86);
INSERT INTO public.program VALUES (15, 2);
INSERT INTO public.program VALUES (15, 16);
INSERT INTO public.program VALUES (15, 32);
INSERT INTO public.program VALUES (15, 87);
INSERT INTO public.program VALUES (16, 51);
INSERT INTO public.program VALUES (16, 69);
INSERT INTO public.program VALUES (16, 71);
INSERT INTO public.program VALUES (16, 73);
INSERT INTO public.program VALUES (16, 82);
INSERT INTO public.program VALUES (16, 111);
INSERT INTO public.program VALUES (17, 101);
INSERT INTO public.program VALUES (17, 103);
INSERT INTO public.program VALUES (18, 26);
INSERT INTO public.program VALUES (18, 135);
INSERT INTO public.program VALUES (19, 87);
INSERT INTO public.program VALUES (19, 94);
INSERT INTO public.program VALUES (20, 66);
INSERT INTO public.program VALUES (20, 89);
INSERT INTO public.program VALUES (21, 2);
INSERT INTO public.program VALUES (21, 3);
INSERT INTO public.program VALUES (21, 12);
INSERT INTO public.program VALUES (21, 66);
INSERT INTO public.program VALUES (22, 8);
INSERT INTO public.program VALUES (22, 35);
INSERT INTO public.program VALUES (22, 40);
INSERT INTO public.program VALUES (22, 61);
INSERT INTO public.program VALUES (22, 68);
INSERT INTO public.program VALUES (22, 91);
INSERT INTO public.program VALUES (23, 31);
INSERT INTO public.program VALUES (23, 38);
INSERT INTO public.program VALUES (23, 70);
INSERT INTO public.program VALUES (23, 72);
INSERT INTO public.program VALUES (24, 12);
INSERT INTO public.program VALUES (24, 54);
INSERT INTO public.program VALUES (24, 132);
INSERT INTO public.program VALUES (25, 6);
INSERT INTO public.program VALUES (25, 35);
INSERT INTO public.program VALUES (25, 53);
INSERT INTO public.program VALUES (25, 91);
INSERT INTO public.program VALUES (26, 36);
INSERT INTO public.program VALUES (26, 55);
INSERT INTO public.program VALUES (27, 14);
INSERT INTO public.program VALUES (27, 17);
INSERT INTO public.program VALUES (27, 29);
INSERT INTO public.program VALUES (27, 40);
INSERT INTO public.program VALUES (27, 53);
INSERT INTO public.program VALUES (27, 83);
INSERT INTO public.program VALUES (28, 50);
INSERT INTO public.program VALUES (28, 57);
INSERT INTO public.program VALUES (28, 78);
INSERT INTO public.program VALUES (28, 138);
INSERT INTO public.program VALUES (29, 35);
INSERT INTO public.program VALUES (29, 46);
INSERT INTO public.program VALUES (30, 36);
INSERT INTO public.program VALUES (30, 53);
INSERT INTO public.program VALUES (30, 78);
INSERT INTO public.program VALUES (30, 138);
INSERT INTO public.program VALUES (31, 31);
INSERT INTO public.program VALUES (31, 33);
INSERT INTO public.program VALUES (31, 90);
INSERT INTO public.program VALUES (31, 116);
INSERT INTO public.program VALUES (32, 21);
INSERT INTO public.program VALUES (32, 67);
INSERT INTO public.program VALUES (33, 11);
INSERT INTO public.program VALUES (33, 19);
INSERT INTO public.program VALUES (33, 35);
INSERT INTO public.program VALUES (33, 55);
INSERT INTO public.program VALUES (33, 87);
INSERT INTO public.program VALUES (33, 137);
INSERT INTO public.program VALUES (34, 14);
INSERT INTO public.program VALUES (34, 26);
INSERT INTO public.program VALUES (34, 48);
INSERT INTO public.program VALUES (34, 80);
INSERT INTO public.program VALUES (34, 134);
INSERT INTO public.program VALUES (35, 31);
INSERT INTO public.program VALUES (35, 43);
INSERT INTO public.program VALUES (35, 49);
INSERT INTO public.program VALUES (35, 50);
INSERT INTO public.program VALUES (35, 73);
INSERT INTO public.program VALUES (36, 33);
INSERT INTO public.program VALUES (36, 111);
INSERT INTO public.program VALUES (36, 122);
INSERT INTO public.program VALUES (36, 127);
INSERT INTO public.program VALUES (36, 129);
INSERT INTO public.program VALUES (37, 24);
INSERT INTO public.program VALUES (37, 63);
INSERT INTO public.program VALUES (37, 74);
INSERT INTO public.program VALUES (37, 79);
INSERT INTO public.program VALUES (37, 92);
INSERT INTO public.program VALUES (37, 113);
INSERT INTO public.program VALUES (38, 11);
INSERT INTO public.program VALUES (38, 55);
INSERT INTO public.program VALUES (38, 66);
INSERT INTO public.program VALUES (38, 77);
INSERT INTO public.program VALUES (39, 29);
INSERT INTO public.program VALUES (39, 115);
INSERT INTO public.program VALUES (39, 127);
INSERT INTO public.program VALUES (39, 133);
INSERT INTO public.program VALUES (40, 30);
INSERT INTO public.program VALUES (40, 75);
INSERT INTO public.program VALUES (40, 106);
INSERT INTO public.program VALUES (40, 133);
INSERT INTO public.program VALUES (41, 3);
INSERT INTO public.program VALUES (41, 25);
INSERT INTO public.program VALUES (41, 102);
INSERT INTO public.program VALUES (41, 132);
INSERT INTO public.program VALUES (42, 54);
INSERT INTO public.program VALUES (42, 112);
INSERT INTO public.program VALUES (42, 113);
INSERT INTO public.program VALUES (42, 127);
INSERT INTO public.program VALUES (42, 132);
INSERT INTO public.program VALUES (43, 11);
INSERT INTO public.program VALUES (43, 18);
INSERT INTO public.program VALUES (43, 29);
INSERT INTO public.program VALUES (43, 59);
INSERT INTO public.program VALUES (43, 67);
INSERT INTO public.program VALUES (43, 138);
INSERT INTO public.program VALUES (44, 50);
INSERT INTO public.program VALUES (44, 67);
INSERT INTO public.program VALUES (44, 106);
INSERT INTO public.program VALUES (44, 117);
INSERT INTO public.program VALUES (44, 140);
INSERT INTO public.program VALUES (45, 61);
INSERT INTO public.program VALUES (45, 62);
INSERT INTO public.program VALUES (45, 98);
INSERT INTO public.program VALUES (45, 130);
INSERT INTO public.program VALUES (45, 134);
INSERT INTO public.program VALUES (45, 142);
INSERT INTO public.program VALUES (46, 1);
INSERT INTO public.program VALUES (46, 43);
INSERT INTO public.program VALUES (46, 47);
INSERT INTO public.program VALUES (46, 98);
INSERT INTO public.program VALUES (46, 108);
INSERT INTO public.program VALUES (47, 52);
INSERT INTO public.program VALUES (47, 78);
INSERT INTO public.program VALUES (47, 79);
INSERT INTO public.program VALUES (47, 86);
INSERT INTO public.program VALUES (47, 131);
INSERT INTO public.program VALUES (47, 138);
INSERT INTO public.program VALUES (48, 34);
INSERT INTO public.program VALUES (48, 47);
INSERT INTO public.program VALUES (48, 77);
INSERT INTO public.program VALUES (48, 111);
INSERT INTO public.program VALUES (49, 90);
INSERT INTO public.program VALUES (49, 122);
INSERT INTO public.program VALUES (50, 59);
INSERT INTO public.program VALUES (50, 108);
INSERT INTO public.program VALUES (51, 13);
INSERT INTO public.program VALUES (51, 31);
INSERT INTO public.program VALUES (51, 131);
INSERT INTO public.program VALUES (52, 28);
INSERT INTO public.program VALUES (52, 54);
INSERT INTO public.program VALUES (52, 98);
INSERT INTO public.program VALUES (53, 7);
INSERT INTO public.program VALUES (53, 55);
INSERT INTO public.program VALUES (53, 87);
INSERT INTO public.program VALUES (53, 90);
INSERT INTO public.program VALUES (53, 93);
INSERT INTO public.program VALUES (53, 125);
INSERT INTO public.program VALUES (54, 71);
INSERT INTO public.program VALUES (54, 96);
INSERT INTO public.program VALUES (54, 113);
INSERT INTO public.program VALUES (54, 141);
INSERT INTO public.program VALUES (55, 15);
INSERT INTO public.program VALUES (55, 26);
INSERT INTO public.program VALUES (55, 133);
INSERT INTO public.program VALUES (56, 43);
INSERT INTO public.program VALUES (56, 110);
INSERT INTO public.program VALUES (56, 139);
INSERT INTO public.program VALUES (57, 17);
INSERT INTO public.program VALUES (57, 32);
INSERT INTO public.program VALUES (57, 37);
INSERT INTO public.program VALUES (57, 47);
INSERT INTO public.program VALUES (57, 67);
INSERT INTO public.program VALUES (57, 77);
INSERT INTO public.program VALUES (58, 1);
INSERT INTO public.program VALUES (58, 20);
INSERT INTO public.program VALUES (58, 60);
INSERT INTO public.program VALUES (58, 112);
INSERT INTO public.program VALUES (58, 125);
INSERT INTO public.program VALUES (59, 13);
INSERT INTO public.program VALUES (59, 124);
INSERT INTO public.program VALUES (60, 3);
INSERT INTO public.program VALUES (60, 22);
INSERT INTO public.program VALUES (60, 35);
INSERT INTO public.program VALUES (60, 51);
INSERT INTO public.program VALUES (60, 125);
INSERT INTO public.program VALUES (61, 54);
INSERT INTO public.program VALUES (61, 65);
INSERT INTO public.program VALUES (62, 15);
INSERT INTO public.program VALUES (62, 103);
INSERT INTO public.program VALUES (63, 27);
INSERT INTO public.program VALUES (63, 100);
INSERT INTO public.program VALUES (64, 55);
INSERT INTO public.program VALUES (64, 104);
INSERT INTO public.program VALUES (64, 110);
INSERT INTO public.program VALUES (65, 3);
INSERT INTO public.program VALUES (65, 9);
INSERT INTO public.program VALUES (65, 35);
INSERT INTO public.program VALUES (65, 60);
INSERT INTO public.program VALUES (65, 65);
INSERT INTO public.program VALUES (65, 78);
INSERT INTO public.program VALUES (66, 21);
INSERT INTO public.program VALUES (66, 32);
INSERT INTO public.program VALUES (66, 75);
INSERT INTO public.program VALUES (66, 118);
INSERT INTO public.program VALUES (67, 10);
INSERT INTO public.program VALUES (67, 41);
INSERT INTO public.program VALUES (67, 87);
INSERT INTO public.program VALUES (68, 39);
INSERT INTO public.program VALUES (68, 53);
INSERT INTO public.program VALUES (68, 74);
INSERT INTO public.program VALUES (68, 127);
INSERT INTO public.program VALUES (69, 12);
INSERT INTO public.program VALUES (69, 45);
INSERT INTO public.program VALUES (69, 102);
INSERT INTO public.program VALUES (70, 2);
INSERT INTO public.program VALUES (70, 44);
INSERT INTO public.program VALUES (70, 50);
INSERT INTO public.program VALUES (71, 42);
INSERT INTO public.program VALUES (71, 50);
INSERT INTO public.program VALUES (71, 61);
INSERT INTO public.program VALUES (71, 94);
INSERT INTO public.program VALUES (71, 123);
INSERT INTO public.program VALUES (72, 8);
INSERT INTO public.program VALUES (72, 23);
INSERT INTO public.program VALUES (72, 51);
INSERT INTO public.program VALUES (72, 76);
INSERT INTO public.program VALUES (72, 87);
INSERT INTO public.program VALUES (72, 107);
INSERT INTO public.program VALUES (73, 33);
INSERT INTO public.program VALUES (73, 85);
INSERT INTO public.program VALUES (73, 116);
INSERT INTO public.program VALUES (74, 29);
INSERT INTO public.program VALUES (74, 65);
INSERT INTO public.program VALUES (74, 101);
INSERT INTO public.program VALUES (75, 4);
INSERT INTO public.program VALUES (75, 35);
INSERT INTO public.program VALUES (75, 36);
INSERT INTO public.program VALUES (75, 69);
INSERT INTO public.program VALUES (75, 81);
INSERT INTO public.program VALUES (76, 8);
INSERT INTO public.program VALUES (76, 34);
INSERT INTO public.program VALUES (76, 42);
INSERT INTO public.program VALUES (76, 53);
INSERT INTO public.program VALUES (76, 126);
INSERT INTO public.program VALUES (77, 86);
INSERT INTO public.program VALUES (77, 102);
INSERT INTO public.program VALUES (77, 117);
INSERT INTO public.program VALUES (77, 129);
INSERT INTO public.program VALUES (78, 11);
INSERT INTO public.program VALUES (78, 13);
INSERT INTO public.program VALUES (79, 65);
INSERT INTO public.program VALUES (79, 82);
INSERT INTO public.program VALUES (79, 117);
INSERT INTO public.program VALUES (79, 126);
INSERT INTO public.program VALUES (79, 131);
INSERT INTO public.program VALUES (80, 31);
INSERT INTO public.program VALUES (80, 51);
INSERT INTO public.program VALUES (81, 15);
INSERT INTO public.program VALUES (81, 21);
INSERT INTO public.program VALUES (81, 22);
INSERT INTO public.program VALUES (81, 73);
INSERT INTO public.program VALUES (81, 92);
INSERT INTO public.program VALUES (81, 133);
INSERT INTO public.program VALUES (82, 11);
INSERT INTO public.program VALUES (82, 115);
INSERT INTO public.program VALUES (83, 23);
INSERT INTO public.program VALUES (83, 59);
INSERT INTO public.program VALUES (83, 76);
INSERT INTO public.program VALUES (83, 91);
INSERT INTO public.program VALUES (83, 139);
INSERT INTO public.program VALUES (84, 25);
INSERT INTO public.program VALUES (84, 41);
INSERT INTO public.program VALUES (84, 53);
INSERT INTO public.program VALUES (84, 87);
INSERT INTO public.program VALUES (84, 104);
INSERT INTO public.program VALUES (85, 72);
INSERT INTO public.program VALUES (85, 77);
INSERT INTO public.program VALUES (85, 103);
INSERT INTO public.program VALUES (85, 121);
INSERT INTO public.program VALUES (85, 133);
INSERT INTO public.program VALUES (85, 137);
INSERT INTO public.program VALUES (86, 83);
INSERT INTO public.program VALUES (86, 95);
INSERT INTO public.program VALUES (86, 124);
INSERT INTO public.program VALUES (87, 71);
INSERT INTO public.program VALUES (87, 93);
INSERT INTO public.program VALUES (88, 5);
INSERT INTO public.program VALUES (88, 84);
INSERT INTO public.program VALUES (88, 133);
INSERT INTO public.program VALUES (89, 13);
INSERT INTO public.program VALUES (89, 14);
INSERT INTO public.program VALUES (89, 62);
INSERT INTO public.program VALUES (89, 68);
INSERT INTO public.program VALUES (89, 72);
INSERT INTO public.program VALUES (90, 10);
INSERT INTO public.program VALUES (90, 20);
INSERT INTO public.program VALUES (90, 78);
INSERT INTO public.program VALUES (90, 125);
INSERT INTO public.program VALUES (91, 26);
INSERT INTO public.program VALUES (91, 133);
INSERT INTO public.program VALUES (92, 6);
INSERT INTO public.program VALUES (92, 7);
INSERT INTO public.program VALUES (92, 60);
INSERT INTO public.program VALUES (92, 133);
INSERT INTO public.program VALUES (92, 136);
INSERT INTO public.program VALUES (93, 6);
INSERT INTO public.program VALUES (93, 9);
INSERT INTO public.program VALUES (93, 22);
INSERT INTO public.program VALUES (93, 23);
INSERT INTO public.program VALUES (93, 64);
INSERT INTO public.program VALUES (94, 7);
INSERT INTO public.program VALUES (94, 55);
INSERT INTO public.program VALUES (94, 82);
INSERT INTO public.program VALUES (94, 116);
INSERT INTO public.program VALUES (95, 25);
INSERT INTO public.program VALUES (95, 64);
INSERT INTO public.program VALUES (95, 77);
INSERT INTO public.program VALUES (95, 86);
INSERT INTO public.program VALUES (95, 98);
INSERT INTO public.program VALUES (95, 109);
INSERT INTO public.program VALUES (96, 70);
INSERT INTO public.program VALUES (96, 71);
INSERT INTO public.program VALUES (97, 19);
INSERT INTO public.program VALUES (97, 54);
INSERT INTO public.program VALUES (97, 70);
INSERT INTO public.program VALUES (97, 74);
INSERT INTO public.program VALUES (97, 86);
INSERT INTO public.program VALUES (98, 22);
INSERT INTO public.program VALUES (98, 126);
INSERT INTO public.program VALUES (99, 9);
INSERT INTO public.program VALUES (99, 36);
INSERT INTO public.program VALUES (99, 81);
INSERT INTO public.program VALUES (99, 142);
INSERT INTO public.program VALUES (100, 4);
INSERT INTO public.program VALUES (100, 83);
INSERT INTO public.program VALUES (100, 86);
INSERT INTO public.program VALUES (100, 104);
INSERT INTO public.program VALUES (100, 105);
INSERT INTO public.program VALUES (101, 1);
INSERT INTO public.program VALUES (101, 8);
INSERT INTO public.program VALUES (101, 54);
INSERT INTO public.program VALUES (101, 78);
INSERT INTO public.program VALUES (101, 96);
INSERT INTO public.program VALUES (102, 65);
INSERT INTO public.program VALUES (102, 102);
INSERT INTO public.program VALUES (102, 105);
INSERT INTO public.program VALUES (102, 113);
INSERT INTO public.program VALUES (102, 114);
INSERT INTO public.program VALUES (102, 140);
INSERT INTO public.program VALUES (103, 15);
INSERT INTO public.program VALUES (103, 23);
INSERT INTO public.program VALUES (103, 71);
INSERT INTO public.program VALUES (103, 100);
INSERT INTO public.program VALUES (103, 106);
INSERT INTO public.program VALUES (104, 42);
INSERT INTO public.program VALUES (104, 79);
INSERT INTO public.program VALUES (104, 136);
INSERT INTO public.program VALUES (104, 141);
INSERT INTO public.program VALUES (105, 41);
INSERT INTO public.program VALUES (105, 87);
INSERT INTO public.program VALUES (105, 140);
INSERT INTO public.program VALUES (106, 1);
INSERT INTO public.program VALUES (106, 112);
INSERT INTO public.program VALUES (107, 1);
INSERT INTO public.program VALUES (107, 48);
INSERT INTO public.program VALUES (107, 85);
INSERT INTO public.program VALUES (108, 49);
INSERT INTO public.program VALUES (108, 91);
INSERT INTO public.program VALUES (108, 108);
INSERT INTO public.program VALUES (108, 124);
INSERT INTO public.program VALUES (108, 128);
INSERT INTO public.program VALUES (109, 61);
INSERT INTO public.program VALUES (109, 69);
INSERT INTO public.program VALUES (110, 41);
INSERT INTO public.program VALUES (110, 48);
INSERT INTO public.program VALUES (110, 51);
INSERT INTO public.program VALUES (110, 88);
INSERT INTO public.program VALUES (110, 118);
INSERT INTO public.program VALUES (110, 128);
INSERT INTO public.program VALUES (111, 18);
INSERT INTO public.program VALUES (111, 44);
INSERT INTO public.program VALUES (111, 112);
INSERT INTO public.program VALUES (111, 127);
INSERT INTO public.program VALUES (111, 140);
INSERT INTO public.program VALUES (112, 92);
INSERT INTO public.program VALUES (112, 109);
INSERT INTO public.program VALUES (112, 142);
INSERT INTO public.program VALUES (113, 43);
INSERT INTO public.program VALUES (113, 58);
INSERT INTO public.program VALUES (113, 101);
INSERT INTO public.program VALUES (113, 128);
INSERT INTO public.program VALUES (113, 135);
INSERT INTO public.program VALUES (114, 20);
INSERT INTO public.program VALUES (114, 43);
INSERT INTO public.program VALUES (114, 101);
INSERT INTO public.program VALUES (115, 97);
INSERT INTO public.program VALUES (115, 98);
INSERT INTO public.program VALUES (115, 125);
INSERT INTO public.program VALUES (116, 12);
INSERT INTO public.program VALUES (116, 47);
INSERT INTO public.program VALUES (116, 56);
INSERT INTO public.program VALUES (116, 71);
INSERT INTO public.program VALUES (116, 75);
INSERT INTO public.program VALUES (116, 123);
INSERT INTO public.program VALUES (117, 6);
INSERT INTO public.program VALUES (117, 35);
INSERT INTO public.program VALUES (117, 50);
INSERT INTO public.program VALUES (117, 80);
INSERT INTO public.program VALUES (117, 107);
INSERT INTO public.program VALUES (117, 117);
INSERT INTO public.program VALUES (118, 13);
INSERT INTO public.program VALUES (118, 85);
INSERT INTO public.program VALUES (118, 114);
INSERT INTO public.program VALUES (119, 4);
INSERT INTO public.program VALUES (119, 8);
INSERT INTO public.program VALUES (119, 38);
INSERT INTO public.program VALUES (119, 54);
INSERT INTO public.program VALUES (119, 115);
INSERT INTO public.program VALUES (120, 13);
INSERT INTO public.program VALUES (120, 17);
INSERT INTO public.program VALUES (120, 60);
INSERT INTO public.program VALUES (120, 86);
INSERT INTO public.program VALUES (120, 105);
INSERT INTO public.program VALUES (121, 3);
INSERT INTO public.program VALUES (121, 27);
INSERT INTO public.program VALUES (121, 79);
INSERT INTO public.program VALUES (121, 100);
INSERT INTO public.program VALUES (121, 116);
INSERT INTO public.program VALUES (122, 34);
INSERT INTO public.program VALUES (122, 95);
INSERT INTO public.program VALUES (122, 125);
INSERT INTO public.program VALUES (123, 34);
INSERT INTO public.program VALUES (123, 69);
INSERT INTO public.program VALUES (123, 90);
INSERT INTO public.program VALUES (123, 102);
INSERT INTO public.program VALUES (124, 32);
INSERT INTO public.program VALUES (124, 124);
INSERT INTO public.program VALUES (125, 6);
INSERT INTO public.program VALUES (125, 17);
INSERT INTO public.program VALUES (125, 104);
INSERT INTO public.program VALUES (125, 108);
INSERT INTO public.program VALUES (125, 127);
INSERT INTO public.program VALUES (126, 29);
INSERT INTO public.program VALUES (126, 40);
INSERT INTO public.program VALUES (126, 91);
INSERT INTO public.program VALUES (126, 95);
INSERT INTO public.program VALUES (127, 5);
INSERT INTO public.program VALUES (127, 9);
INSERT INTO public.program VALUES (127, 10);
INSERT INTO public.program VALUES (127, 64);
INSERT INTO public.program VALUES (127, 96);
INSERT INTO public.program VALUES (128, 8);
INSERT INTO public.program VALUES (128, 56);
INSERT INTO public.program VALUES (128, 62);
INSERT INTO public.program VALUES (128, 93);
INSERT INTO public.program VALUES (128, 121);
INSERT INTO public.program VALUES (128, 130);
INSERT INTO public.program VALUES (129, 54);
INSERT INTO public.program VALUES (129, 72);
INSERT INTO public.program VALUES (129, 74);
INSERT INTO public.program VALUES (129, 138);
INSERT INTO public.program VALUES (130, 1);
INSERT INTO public.program VALUES (130, 19);
INSERT INTO public.program VALUES (130, 41);
INSERT INTO public.program VALUES (130, 48);
INSERT INTO public.program VALUES (130, 139);
INSERT INTO public.program VALUES (130, 140);
INSERT INTO public.program VALUES (131, 24);
INSERT INTO public.program VALUES (131, 34);
INSERT INTO public.program VALUES (131, 65);
INSERT INTO public.program VALUES (131, 108);
INSERT INTO public.program VALUES (131, 114);
INSERT INTO public.program VALUES (132, 33);
INSERT INTO public.program VALUES (132, 56);
INSERT INTO public.program VALUES (132, 78);
INSERT INTO public.program VALUES (132, 84);
INSERT INTO public.program VALUES (132, 96);
INSERT INTO public.program VALUES (133, 7);
INSERT INTO public.program VALUES (133, 37);
INSERT INTO public.program VALUES (133, 71);
INSERT INTO public.program VALUES (134, 13);
INSERT INTO public.program VALUES (134, 142);
INSERT INTO public.program VALUES (135, 18);
INSERT INTO public.program VALUES (135, 51);
INSERT INTO public.program VALUES (135, 62);
INSERT INTO public.program VALUES (135, 118);
INSERT INTO public.program VALUES (136, 13);
INSERT INTO public.program VALUES (136, 15);
INSERT INTO public.program VALUES (136, 22);
INSERT INTO public.program VALUES (136, 36);
INSERT INTO public.program VALUES (136, 105);
INSERT INTO public.program VALUES (136, 122);
INSERT INTO public.program VALUES (137, 37);
INSERT INTO public.program VALUES (137, 114);
INSERT INTO public.program VALUES (137, 119);
INSERT INTO public.program VALUES (138, 29);
INSERT INTO public.program VALUES (138, 44);
INSERT INTO public.program VALUES (138, 77);
INSERT INTO public.program VALUES (138, 108);
INSERT INTO public.program VALUES (139, 33);
INSERT INTO public.program VALUES (139, 39);
INSERT INTO public.program VALUES (139, 63);
INSERT INTO public.program VALUES (139, 109);
INSERT INTO public.program VALUES (139, 125);
INSERT INTO public.program VALUES (140, 49);
INSERT INTO public.program VALUES (140, 128);
INSERT INTO public.program VALUES (141, 9);
INSERT INTO public.program VALUES (141, 22);
INSERT INTO public.program VALUES (142, 58);
INSERT INTO public.program VALUES (142, 73);
INSERT INTO public.program VALUES (142, 94);
INSERT INTO public.program VALUES (142, 134);
INSERT INTO public.program VALUES (142, 135);
INSERT INTO public.program VALUES (143, 54);
INSERT INTO public.program VALUES (143, 122);
INSERT INTO public.program VALUES (143, 126);
INSERT INTO public.program VALUES (143, 128);
INSERT INTO public.program VALUES (143, 142);
INSERT INTO public.program VALUES (144, 31);
INSERT INTO public.program VALUES (144, 91);
INSERT INTO public.program VALUES (144, 111);
INSERT INTO public.program VALUES (144, 117);
INSERT INTO public.program VALUES (145, 22);
INSERT INTO public.program VALUES (145, 60);
INSERT INTO public.program VALUES (145, 71);
INSERT INTO public.program VALUES (145, 73);
INSERT INTO public.program VALUES (145, 118);
INSERT INTO public.program VALUES (146, 8);
INSERT INTO public.program VALUES (146, 120);
INSERT INTO public.program VALUES (147, 3);
INSERT INTO public.program VALUES (147, 85);
INSERT INTO public.program VALUES (148, 20);
INSERT INTO public.program VALUES (148, 28);
INSERT INTO public.program VALUES (148, 77);
INSERT INTO public.program VALUES (148, 78);
INSERT INTO public.program VALUES (148, 100);
INSERT INTO public.program VALUES (149, 8);
INSERT INTO public.program VALUES (149, 102);
INSERT INTO public.program VALUES (149, 126);
INSERT INTO public.program VALUES (149, 133);
INSERT INTO public.program VALUES (150, 2);
INSERT INTO public.program VALUES (150, 60);
INSERT INTO public.program VALUES (150, 104);
INSERT INTO public.program VALUES (151, 15);
INSERT INTO public.program VALUES (151, 31);
INSERT INTO public.program VALUES (151, 103);
INSERT INTO public.program VALUES (152, 2);
INSERT INTO public.program VALUES (152, 18);
INSERT INTO public.program VALUES (152, 83);
INSERT INTO public.program VALUES (152, 95);
INSERT INTO public.program VALUES (153, 23);
INSERT INTO public.program VALUES (153, 35);
INSERT INTO public.program VALUES (153, 68);
INSERT INTO public.program VALUES (153, 118);
INSERT INTO public.program VALUES (153, 127);
INSERT INTO public.program VALUES (154, 15);
INSERT INTO public.program VALUES (154, 38);
INSERT INTO public.program VALUES (154, 55);
INSERT INTO public.program VALUES (154, 65);
INSERT INTO public.program VALUES (154, 111);
INSERT INTO public.program VALUES (154, 137);
INSERT INTO public.program VALUES (155, 20);
INSERT INTO public.program VALUES (155, 33);
INSERT INTO public.program VALUES (155, 36);
INSERT INTO public.program VALUES (155, 101);
INSERT INTO public.program VALUES (155, 105);
INSERT INTO public.program VALUES (155, 136);
INSERT INTO public.program VALUES (156, 25);
INSERT INTO public.program VALUES (156, 123);
INSERT INTO public.program VALUES (157, 3);
INSERT INTO public.program VALUES (157, 48);
INSERT INTO public.program VALUES (158, 4);
INSERT INTO public.program VALUES (158, 45);
INSERT INTO public.program VALUES (158, 88);
INSERT INTO public.program VALUES (159, 54);
INSERT INTO public.program VALUES (159, 55);
INSERT INTO public.program VALUES (159, 90);
INSERT INTO public.program VALUES (159, 105);
INSERT INTO public.program VALUES (159, 113);
INSERT INTO public.program VALUES (159, 137);
INSERT INTO public.program VALUES (160, 79);
INSERT INTO public.program VALUES (160, 82);
INSERT INTO public.program VALUES (161, 14);
INSERT INTO public.program VALUES (161, 23);
INSERT INTO public.program VALUES (161, 88);
INSERT INTO public.program VALUES (161, 118);
INSERT INTO public.program VALUES (161, 123);
INSERT INTO public.program VALUES (162, 11);
INSERT INTO public.program VALUES (162, 29);
INSERT INTO public.program VALUES (162, 64);
INSERT INTO public.program VALUES (162, 105);
INSERT INTO public.program VALUES (162, 115);
INSERT INTO public.program VALUES (163, 87);
INSERT INTO public.program VALUES (163, 110);
INSERT INTO public.program VALUES (164, 20);
INSERT INTO public.program VALUES (164, 35);
INSERT INTO public.program VALUES (164, 82);
INSERT INTO public.program VALUES (164, 118);
INSERT INTO public.program VALUES (164, 138);
INSERT INTO public.program VALUES (165, 14);
INSERT INTO public.program VALUES (165, 26);
INSERT INTO public.program VALUES (165, 65);
INSERT INTO public.program VALUES (165, 98);
INSERT INTO public.program VALUES (166, 54);
INSERT INTO public.program VALUES (166, 61);
INSERT INTO public.program VALUES (166, 82);
INSERT INTO public.program VALUES (166, 83);
INSERT INTO public.program VALUES (166, 90);
INSERT INTO public.program VALUES (166, 93);
INSERT INTO public.program VALUES (167, 61);
INSERT INTO public.program VALUES (167, 86);
INSERT INTO public.program VALUES (168, 16);
INSERT INTO public.program VALUES (168, 22);
INSERT INTO public.program VALUES (168, 79);
INSERT INTO public.program VALUES (169, 7);
INSERT INTO public.program VALUES (169, 22);
INSERT INTO public.program VALUES (169, 129);
INSERT INTO public.program VALUES (170, 29);
INSERT INTO public.program VALUES (170, 122);
INSERT INTO public.program VALUES (171, 83);
INSERT INTO public.program VALUES (171, 85);
INSERT INTO public.program VALUES (171, 104);
INSERT INTO public.program VALUES (171, 130);
INSERT INTO public.program VALUES (171, 139);
INSERT INTO public.program VALUES (172, 43);
INSERT INTO public.program VALUES (172, 54);
INSERT INTO public.program VALUES (172, 116);
INSERT INTO public.program VALUES (172, 124);
INSERT INTO public.program VALUES (173, 31);
INSERT INTO public.program VALUES (173, 33);
INSERT INTO public.program VALUES (173, 65);
INSERT INTO public.program VALUES (173, 83);
INSERT INTO public.program VALUES (174, 10);
INSERT INTO public.program VALUES (174, 29);
INSERT INTO public.program VALUES (174, 32);
INSERT INTO public.program VALUES (174, 113);
INSERT INTO public.program VALUES (174, 114);
INSERT INTO public.program VALUES (175, 41);
INSERT INTO public.program VALUES (175, 97);
INSERT INTO public.program VALUES (175, 99);
INSERT INTO public.program VALUES (175, 105);
INSERT INTO public.program VALUES (175, 130);
INSERT INTO public.program VALUES (176, 35);
INSERT INTO public.program VALUES (176, 67);
INSERT INTO public.program VALUES (176, 90);
INSERT INTO public.program VALUES (176, 117);
INSERT INTO public.program VALUES (176, 135);
INSERT INTO public.program VALUES (177, 73);
INSERT INTO public.program VALUES (177, 75);
INSERT INTO public.program VALUES (177, 137);
INSERT INTO public.program VALUES (178, 30);
INSERT INTO public.program VALUES (178, 60);
INSERT INTO public.program VALUES (178, 97);
INSERT INTO public.program VALUES (178, 103);
INSERT INTO public.program VALUES (179, 62);
INSERT INTO public.program VALUES (179, 126);
INSERT INTO public.program VALUES (180, 37);
INSERT INTO public.program VALUES (180, 38);
INSERT INTO public.program VALUES (180, 102);
INSERT INTO public.program VALUES (180, 109);
INSERT INTO public.program VALUES (180, 129);
INSERT INTO public.program VALUES (181, 21);
INSERT INTO public.program VALUES (181, 26);
INSERT INTO public.program VALUES (181, 28);
INSERT INTO public.program VALUES (182, 19);
INSERT INTO public.program VALUES (182, 42);
INSERT INTO public.program VALUES (182, 112);
INSERT INTO public.program VALUES (182, 135);
INSERT INTO public.program VALUES (183, 65);
INSERT INTO public.program VALUES (183, 72);
INSERT INTO public.program VALUES (183, 83);
INSERT INTO public.program VALUES (183, 85);
INSERT INTO public.program VALUES (183, 121);
INSERT INTO public.program VALUES (184, 5);
INSERT INTO public.program VALUES (184, 8);
INSERT INTO public.program VALUES (184, 17);
INSERT INTO public.program VALUES (184, 34);
INSERT INTO public.program VALUES (184, 40);
INSERT INTO public.program VALUES (185, 15);
INSERT INTO public.program VALUES (185, 33);
INSERT INTO public.program VALUES (185, 91);
INSERT INTO public.program VALUES (185, 137);
INSERT INTO public.program VALUES (186, 23);
INSERT INTO public.program VALUES (186, 51);
INSERT INTO public.program VALUES (187, 55);
INSERT INTO public.program VALUES (187, 114);
INSERT INTO public.program VALUES (187, 128);
INSERT INTO public.program VALUES (187, 138);
INSERT INTO public.program VALUES (188, 15);
INSERT INTO public.program VALUES (188, 31);
INSERT INTO public.program VALUES (188, 66);
INSERT INTO public.program VALUES (188, 132);
INSERT INTO public.program VALUES (189, 67);
INSERT INTO public.program VALUES (189, 121);
INSERT INTO public.program VALUES (189, 131);
INSERT INTO public.program VALUES (189, 142);
INSERT INTO public.program VALUES (190, 11);
INSERT INTO public.program VALUES (190, 15);
INSERT INTO public.program VALUES (190, 37);
INSERT INTO public.program VALUES (190, 46);
INSERT INTO public.program VALUES (190, 55);
INSERT INTO public.program VALUES (191, 5);
INSERT INTO public.program VALUES (191, 11);
INSERT INTO public.program VALUES (191, 76);
INSERT INTO public.program VALUES (191, 87);
INSERT INTO public.program VALUES (191, 116);
INSERT INTO public.program VALUES (192, 26);
INSERT INTO public.program VALUES (192, 51);
INSERT INTO public.program VALUES (192, 74);
INSERT INTO public.program VALUES (193, 48);
INSERT INTO public.program VALUES (193, 49);
INSERT INTO public.program VALUES (193, 75);
INSERT INTO public.program VALUES (194, 38);
INSERT INTO public.program VALUES (194, 42);
INSERT INTO public.program VALUES (194, 81);
INSERT INTO public.program VALUES (195, 2);
INSERT INTO public.program VALUES (195, 66);
INSERT INTO public.program VALUES (196, 37);
INSERT INTO public.program VALUES (196, 67);
INSERT INTO public.program VALUES (196, 125);
INSERT INTO public.program VALUES (197, 78);
INSERT INTO public.program VALUES (197, 95);
INSERT INTO public.program VALUES (197, 123);
INSERT INTO public.program VALUES (197, 127);
INSERT INTO public.program VALUES (198, 14);
INSERT INTO public.program VALUES (198, 54);
INSERT INTO public.program VALUES (198, 77);
INSERT INTO public.program VALUES (198, 111);
INSERT INTO public.program VALUES (198, 113);
INSERT INTO public.program VALUES (199, 40);
INSERT INTO public.program VALUES (199, 91);
INSERT INTO public.program VALUES (199, 99);
INSERT INTO public.program VALUES (200, 11);
INSERT INTO public.program VALUES (200, 63);
INSERT INTO public.program VALUES (200, 67);
INSERT INTO public.program VALUES (200, 101);
INSERT INTO public.program VALUES (200, 131);


--
-- TOC entry 3874 (class 0 OID 41394)
-- Dependencies: 226
-- Data for Name: stages; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.stages OVERRIDING SYSTEM VALUE VALUES (1, 'Orange', 200);
INSERT INTO public.stages OVERRIDING SYSTEM VALUE VALUES (2, 'Arena', 150);
INSERT INTO public.stages OVERRIDING SYSTEM VALUE VALUES (3, 'Avalon', 120);
INSERT INTO public.stages OVERRIDING SYSTEM VALUE VALUES (4, 'Apollo', 100);
INSERT INTO public.stages OVERRIDING SYSTEM VALUE VALUES (5, 'Pavilion', 80);
INSERT INTO public.stages OVERRIDING SYSTEM VALUE VALUES (6, 'Gloria', 50);
INSERT INTO public.stages OVERRIDING SYSTEM VALUE VALUES (7, 'Eos', 60);
INSERT INTO public.stages OVERRIDING SYSTEM VALUE VALUES (8, 'Rising', 70);


--
-- TOC entry 3877 (class 0 OID 41550)
-- Dependencies: 229
-- Data for Name: wristbands; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.wristbands OVERRIDING SYSTEM VALUE VALUES (1, 'Partout');
INSERT INTO public.wristbands OVERRIDING SYSTEM VALUE VALUES (2, 'Wednesday');
INSERT INTO public.wristbands OVERRIDING SYSTEM VALUE VALUES (3, 'Thursday');
INSERT INTO public.wristbands OVERRIDING SYSTEM VALUE VALUES (4, 'Friday');
INSERT INTO public.wristbands OVERRIDING SYSTEM VALUE VALUES (5, 'Saturday');


--
-- TOC entry 3885 (class 0 OID 0)
-- Dependencies: 220
-- Name: artists_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.artists_id_seq', 126, true);


--
-- TOC entry 3886 (class 0 OID 0)
-- Dependencies: 222
-- Name: concerts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.concerts_id_seq', 142, true);


--
-- TOC entry 3887 (class 0 OID 0)
-- Dependencies: 224
-- Name: guests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.genres_id_seq', 12, true);


--
-- Name: guests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.guests_id_seq', 200, true);


--
-- TOC entry 3888 (class 0 OID 0)
-- Dependencies: 227
-- Name: stages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.stages_id_seq', 8, true);


--
-- TOC entry 3889 (class 0 OID 0)
-- Dependencies: 228
-- Name: wristband_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wristband_id_seq', 5, true);


--
-- TOC entry 3696 (class 2606 OID 41402)
-- Name: artists artists_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_name_key UNIQUE (name);


--
-- Name: artist_genre artist_genre_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artist_genre
    ADD CONSTRAINT artist_genre_pkey PRIMARY KEY (artist_id, genre_id);


--
-- TOC entry 3698 (class 2606 OID 41404)
-- Name: artists artists_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_pkey PRIMARY KEY (id);


--
-- TOC entry 3702 (class 2606 OID 41408)
-- Name: concerts concerts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concerts
    ADD CONSTRAINT concerts_pkey PRIMARY KEY (id);


--
-- Name: genres genres_genre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_genre_key UNIQUE (genre);


--
-- Name: genres genres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_pkey PRIMARY KEY (id);


--
-- TOC entry 3704 (class 2606 OID 41410)
-- Name: guests guests_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.guests
    ADD CONSTRAINT guests_email_key UNIQUE (email);


--
-- TOC entry 3706 (class 2606 OID 41412)
-- Name: guests guests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.guests
    ADD CONSTRAINT guests_pkey PRIMARY KEY (id);


--
-- TOC entry 3708 (class 2606 OID 41414)
-- Name: program program_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.program
    ADD CONSTRAINT program_pkey PRIMARY KEY (guest_id, concert_id);


--
-- TOC entry 3710 (class 2606 OID 41416)
-- Name: stages stages_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stages
    ADD CONSTRAINT stages_name_key UNIQUE (name);


--
-- TOC entry 3712 (class 2606 OID 41418)
-- Name: stages stages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stages
    ADD CONSTRAINT stages_pkey PRIMARY KEY (id);


--
-- Name: stages stages_capacity_check; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stages
    ADD CONSTRAINT stages_capacity_check CHECK (capacity > 0 AND capacity <= 200);


--
-- TOC entry 3714 (class 2606 OID 41557)
-- Name: wristbands wristband_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wristbands
    ADD CONSTRAINT wristband_pkey PRIMARY KEY (id);


--
-- Name: wristbands wristband_type_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wristbands
    ADD CONSTRAINT wristband_type_key UNIQUE (type);


--
-- Name: artist_genre artist_genre_artist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artist_genre
    ADD CONSTRAINT artist_genre_artist_id_fkey FOREIGN KEY (artist_id) REFERENCES public.artists(id);


--
-- Name: artist_genre artist_genre_genre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artist_genre
    ADD CONSTRAINT artist_genre_genre_id_fkey FOREIGN KEY (genre_id) REFERENCES public.genres(id);


--
-- TOC entry 3715 (class 2606 OID 41419)
-- Name: concerts concerts_artist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concerts
    ADD CONSTRAINT concerts_artist_id_fkey FOREIGN KEY (artist_id) REFERENCES public.artists(id);


--
-- TOC entry 3716 (class 2606 OID 41424)
-- Name: concerts concerts_stage_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concerts
    ADD CONSTRAINT concerts_stage_id_fkey FOREIGN KEY (stage_id) REFERENCES public.stages(id);


--
-- TOC entry 3717 (class 2606 OID 41429)
-- Name: program program_concert_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.program
    ADD CONSTRAINT program_concert_id_fkey FOREIGN KEY (concert_id) REFERENCES public.concerts(id);


--
-- TOC entry 3718 (class 2606 OID 41434)
-- Name: program program_guest_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.program
    ADD CONSTRAINT program_guest_id_fkey FOREIGN KEY (guest_id) REFERENCES public.guests(id);


--
-- TOC entry 3719 (class 2606 OID 41558)
-- Name: guests guests_wristband_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.guests
    ADD CONSTRAINT guests_wristband_id_fkey FOREIGN KEY (wristband_id) REFERENCES public.wristbands(id);


--
-- TOC entry 3884 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;


-- Completed on 2026-12-01 14:35:42 CET

--
-- PostgreSQL database dump complete
--

