--
-- PostgreSQL database dump
--

\restrict ed62HbpAmDHbQohbtRmCOMJQa61Z10WmqNhnHFkvtbV6uudkyVL0bwR8xPaTcGk

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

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
-- Name: posts_set_timestamps(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.posts_set_timestamps() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF TG_OP = 'UPDATE' THEN
    NEW.updated_at = NOW();
  END IF;
  IF NEW.is_published AND NEW.published_at IS NULL THEN
    NEW.published_at = NOW();
  END IF;
  RETURN NEW;
END;
$$;


ALTER FUNCTION public.posts_set_timestamps() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: posts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posts (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    slug character varying(255) NOT NULL,
    excerpt text,
    content text NOT NULL,
    author character varying(100) DEFAULT 'Jean Choi'::character varying NOT NULL,
    image_url character varying(500),
    is_published boolean DEFAULT false NOT NULL,
    published_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_slug_format CHECK (((slug)::text ~ '^[a-z0-9]+(-[a-z0-9]+)*$'::text))
);


ALTER TABLE public.posts OWNER TO postgres;

--
-- Name: posts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.posts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.posts_id_seq OWNER TO postgres;

--
-- Name: posts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posts_id_seq OWNED BY public.posts.id;


--
-- Name: posts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts ALTER COLUMN id SET DEFAULT nextval('public.posts_id_seq'::regclass);


--
-- Data for Name: posts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.posts (id, title, slug, excerpt, content, author, image_url, is_published, published_at, created_at, updated_at) FROM stdin;
1	Memorization Techniques	blog-post-1	The following are key memorization techniques: visualization sounds and peg words for long digit numbers mneomonics linking and storytelling graphs for spatial memorization Visualization Use ridiculou...	<img class="article-image" src="images/article-pictures/blog-1-plant-brain-image-1.jpeg" alt="art depicting a plant coming out of head" />\n<p>The following are key memorization techniques:<p>\n<ul>\n    <li>visualization</li>\n    <li>sounds and peg words for long digit numbers</li>\n    <li>mneomonics</li> \n    <li>linking and storytelling</li>\n    <li>graphs for spatial memorization</li>\n</ul>\n<hr class="section-divider">\n<h3>Visualization</h3>\n<ul class="center-list">\n    <li>Use ridiculous imagery to represent what you are trying to memorize</li>\n    <li>It's important to really visualize the imagery in your head, this makes future recall faster</li>\n</ul>\n<p>What makes something memorable? Usually something that is out of the ordinary or special in some way is usually much easier to remember than something banal. The more ridiculous the imager is, the easier it will be to remember. Remembering names to faces is one way you can apply this. For example, you meet someone named Beatrice. You could visualize a giant bee coming out their hair that is a huge trickster, maybe a bunch of trick props falling out of the bees pockets. Bee-tricks is enough to remember Beatrice. This seems easy enough, but applying this in real life in real time is much harder than it seems. </p>\n<p>For example, I was recently at a book club meeting and everyone went around introducing themselves. For a group of 10, this happened in a matter of a minute or two. That's not a lot of time to think of an extravagent unique imagery for each name before the next person introduces themself. I remember someone introduced themselves as Sierra, and I was still trying to think of how to remember her name two introductions later. To combat this, it is crucial to practice coming up with memorable images in real life, and doing this often. With time and practice, steadily one will get quicker. </p>\n<hr class="section-divider">\n<h3>Sounds and Peg Words for Long Digit Numbers</h3>\n<ul class="center-list">\n    <li>Assign a sound to numbers 0-9</li>\n    <li>Using that sound, pick a ""peg word"" for each digit 0-9</li>\n</ul>\n<p>For the numbers 0-9, associate each number with a sound/ letter (excluding vowels). The following is commonly used: </p>\n<ul class="center-list-no-style">\n    <li>1 = t or d. A typewritten small t has one downstroke.</li>\n    <li>2 = n. A typewritten small n has two downstrokes.</li>\n    <li>3 = m. A typewritten small m has three downstrokes. </li>\n    <li>4 = r. The word four ends with an r. </li>\n    <li>5 = L. The five fingers, thumb out, form an L.</li>\n    <li>6 = j, sh, ch, soft g. A 6 and a capital J are almost mirror images. </li>\n    <li>7 = k, hard c, hard g. You can make a capital k with two 7's.</li>\n    <li>8 = f, v, ph. An 8 and a handwritten f look similar. </li>\n    <li>9 = p or b. A 9 and a P are mirror images. </li>\n    <li>0 = z, s, soft c. The first sound in the word zero is z. </li>\n</ul>\n<p>Once this association is memorized, pick a word for each number. These words are peg words. Both peg words or the phonetic numbers can be used to remember long digit numbers.  </p>\n<ul class="center-list-no-style">\n    <li>1 = Tie</li>\n    <li>2 = Noah</li>\n    <li>3 = Ma</li>\n    <li>4 = Rye</li>\n    <li>5 = Law</li>\n    <li>6 = Shoe</li>\n    <li>7 = Cow</li>\n    <li>8 = Ivy</li>\n    <li>9 = Bee</li>\n    <li>10 = Toes</li>\n</ul>\n<p>In summary, to remember numbers: change numbers into a sound -> word -> image.</p>\n<hr class="section-divider">\n<h3>Menumonics</h3>\n<ul class="center-list">\n    <li>Can be combined with pegwords to remember long digits</li>\n    <li>Intuitive</li>\n    <li>No limit to the arrangement/combination of words used</li>\n</ul>\n<p>This is something that most people are familiar with or have used before. Common examples include PEMDAS (Please Exuse My Dear Aunt Sally) and NESW (Never Eat Soggy Waffles). Let's say someone is trying to remember the first 10 decimal places for pi are (3.1415926535). Using the associated number-sounds, one could make up the following sentence: The rhino trampled on lazy penguins and naked jellyfish while laughing monkeys looked. You could also apply just the letters for something shorter for instance, The Tu r t le will pu ni j//sh  lame losers. </p>\n<hr class="section-divider">\n<h3>Linking and Storytelling</h3>\n<ul class="center-list">\n    <li>Use vivd imagery that connects the current part to the next part of what you are trying to remember</li>\n    <li>Can infinitely nest links</li>\n</ul>\n<p>Let's say you are trying to memorize the first ten presidents. You can utilize things that are already deeply ingrained in your brain to help you remember something new. For example, your childhood house is something that you could not forget even if you wanted to. You can use this to your advantage. You can associate an image/word/whatever to each president and place them throughout the house you would naturally walk through. For example, I would naturally walk through the front door, through the entryway, down the hallway to the kitchen. I can scatter the imagery associated with each president in order of the path I walk. Now all you have to do is visualize walking through your house and recalling the item associated with each president as you walk. This is a concept that utilizes core memories, to create new associations and memories. </p>\n<hr class="section-divider">\n<h3>Graphs for Spatial Memorization</h3>\n<ul class="center-list">\n    <li>Use a common graph for spatial memorization</li>\n</ul>\n<p>For spatial memorization or locations, a simple graph can be used. Using rows A-J and columns 1-10 would look something like the following: </p>\n<img class="article-image" src="images/article-pictures/blog-1-spatial-graph-image-2.png" alt="grid example to use with spatial memorization technique" />\n<p>Let's say you are in a giant mall and know you want to visit a handful of stores. You can place each store in a specific coordinate then use pegwords and imagery to remember the location of that store using the appropriate row and column. This can be applied to not only physical locations but anything where remembering placement would be helpful.</p>\n<hr class="section-divider">\n<h3>Conclusion</h3>\n<p>The two most important things to help with remembering something seems to be:</p>\n<ul class="center-list">\n    <li>practicing these techniques in real life and as often as you can</li>\n    <li>the more ridiculous the imagery the more memorable </li>\n</ul>\n<p>Good memorization does not equal intelligence, but it is incredibly useful. When learning a new subject, there are often fundamental concepts may be hard to grasp or can be tricky to remember naturally. I found that the more complicated a concept is, the more foreign it will seem, making it harder to recall. Applying these memory techniques are a great way to quickly engrain them into your brain until you get to a point where the concepts make sense. </p>	Jean Choi	\N	t	2026-02-10 20:46:00-05	2026-02-10 20:46:00-05	2026-11-30 19:41:59.153524-05
2	Rubiks Cubes and Giants	blog-post-2	The similarities between Rubiks Cubes and Giants.	<p>How long do you think it would take you to solve a Rubik's cube with no hints? Scenario: It is the year 1815 and you are sitting on your bed when suddenly, a Rubik's cube falls into your lap. You somehow understand that this is a puzzle that once scrambled, can always be returned to its original state of all matching sides. You've never seen a Rubik's cube before, no one else you know has seen or solved one, and there are no known solving algorithms available. Under these conditions, how long do you think it would take you to solve a Rubik's cube?</p>\n<img class="article-image" src="images/article-pictures/blog-2-rubiks-white-cross-image-1.jpeg" alt="white cross technique shown in Rubik's cube" />\n<p>When I first decided I wanted to learn how to solve a Rubik's cube, I was intent on trying to solve it without using any hints. I did not get far and my impatience got the better of me, so I ended up looking up basic algorithms later that night. The common first step to solving the Rubkik's cube for beginners is the white cross. The user needs to solve the white cross AND align the white colored edges in the correct order.</p>\n<p>Helpful website containing algorithms and tips: <a href="https://solvethecube.com">solvethecube.com</a></p>\n<p>Once I read this, I was shocked at how obvious this seemed and why I did not originally start with this approach. I was actually trying to solve the cube face by face which I later found out is not efficient and not the recommend approach for beginners. Anyways, this got me thinking about how long it would have taken me to realize I should solve layer by layer rather than face by face.  It fascinated me that what seemed like a little pebble of knowledge could have catapulted the progression of something. </p>\n<p>I also felt very silly for not having thought of this yet when this method was presented to me, the logic completely fell into place and I did not contest it. I think a lot of us can relate to this feeling. Kind of like when you are close to solving a math problem but when the solution is shown to you, you curse yourself for having been so close yet so far. To make myself feel better about this, I thought of the number zero.</p>\n<p> Today, the number zero is a core concept in mathematics and it's hard to imagine the number system without it. Yet Europe had an entire number system without zero until the 13th century. The concept of nothing seems very intuitive, yet it wasn't until the 13th century when Europe embraced zero into the number system and positional notation.</p>\n<p>It's amazing what these "obvious concepts" to us today took the best scientists over the course of centuries to establish. It is all around us and the phrase ""we stand on the shoulders of giants"" could not be more true. If it wasn't for those before me, how long would it have taken me to figure out recursion? And then Tabulation in DP? How many months or years would I have wasted racking my brain to  derive a few lines of code that are crammed inside textbooks alongside other lines of code that hold so much logic and thinking that led to those lines. So this is a short tribute to all those giants who've done so much thinking before me, and hopefully so I can add some of my own thinking. </p>	Jean Choi	\N	t	2026-07-17 18:34:00-04	2026-07-17 18:34:00-04	2026-11-30 20:28:09.435014-05
\.


--
-- Name: posts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posts_id_seq', 2, true);


--
-- Name: posts posts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_pkey PRIMARY KEY (id);


--
-- Name: posts posts_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_slug_key UNIQUE (slug);


--
-- Name: idx_posts_published; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_posts_published ON public.posts USING btree (is_published, published_at DESC);


--
-- Name: posts trg_posts_timestamps; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_posts_timestamps BEFORE INSERT OR UPDATE ON public.posts FOR EACH ROW EXECUTE FUNCTION public.posts_set_timestamps();


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO blog_reader;


--
-- Name: TABLE posts; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.posts TO blog_reader;


--
-- PostgreSQL database dump complete
--

\unrestrict ed62HbpAmDHbQohbtRmCOMJQa61Z10WmqNhnHFkvtbV6uudkyVL0bwR8xPaTcGk

