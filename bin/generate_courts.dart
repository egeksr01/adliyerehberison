import 'dart:io';

const rawData = '''1.ağır ceza mahkemesi/B blok batı/ -4.kat
2.ağır ceza mahkemesi/B blok batı/ -4.kat
3.ağır ceza mahkemesi/B blok batı/ -4.kat
4.ağır ceza mahkemesi/B blok batı/ -4.kat
5.ağır ceza mahkemesi/B blok doğu/ -4.kat
6.ağır ceza mahkemesi/B blok doğu/ -4.kat
7.ağır ceza mahkemesi/B blok doğu/ -4.kat
8.ağır ceza mahkemesi/B blok doğu/ -4.kat
9.ağır ceza mahkemesi/B blok batı/ -3.kat
10.ağır ceza mahkemesi/B blok batı/ -3.kat
11.ağır ceza mahkemesi/B blok batı/ -3.kat
12.ağır ceza mahkemesi/B blok batı/ -3.kat
13.ağır ceza mahkemesi/B blok doğu/ -3.kat
14.ağır ceza mahkemesi/B blok doğu/ -3.kat
15.ağır ceza mahkemesi/B blok doğu/ -3.kat
16.ağır ceza mahkemesi/B blok doğu/ -3.kat
17.ağır ceza mahkemesi/B blok doğu/ -3.kat
18.ağır ceza mahkemesi/B blok doğu/ -2.kat
19.ağır ceza mahkemesi/B blok doğu/ -2.kat
20.ağır ceza mahkemesi/B blok doğu/ -2.kat
21.ağır ceza mahkemesi/B blok doğu/ -2.kat
22.ağır ceza mahkemesi/B blok doğu/ -2.kat
23.ağır ceza mahkemesi/B blok doğu/ -2.kat
24.ağır ceza mahkemesi/B blok doğu/ -2.kat
25.ağır ceza mahkemesi/B blok doğu/ -2.kat
26.ağır ceza mahkemesi/B blok doğu/ -2.kat
27.ağır ceza mahkemesi/B blok doğu/ -2.kat
1.aile mahkemesi/B blok batı/ 3.kat
2.aile mahkemesi/B blok batı/ 3.kat
3.aile mahkemesi/B blok batı/ 3.kat
4.aile mahkemesi/B blok batı/ 3.kat
5.aile mahkemesi/B blok batı/ 3.kat
6.aile mahkemesi/B blok batı/ 3.kat
7.aile mahkemesi/B blok batı/ 3.kat
8.aile mahkemesi/B blok batı/ 3.kat
9.aile mahkemesi/B blok batı/ 3.kat
10.aile mahkemesi/B blok batı/ 3.kat
11.aile mahkemesi/B blok doğu/ 3.kat
12.aile mahkemesi/B blok doğu/ 3.kat
13.aile mahkemesi/B blok doğu/ 3.kat
14.aile mahkemesi/B blok doğu/ 3.kat
15.aile mahkemesi/B blok doğu/ 3.kat
16.aile mahkemesi/B blok doğu/ 3.kat
17.aile mahkemesi/B blok doğu/ 3.kat
18.aile mahkemesi/B blok doğu/ 3.kat
19.aile mahkemesi/B blok doğu/ 3.kat
20.aile mahkemesi/B blok doğu/ 3.kat
21.aile mahkemesi/B blok doğu/ 2.kat
22.aile mahkemesi/B blok doğu/ 2.kat
23.aile mahkemesi/B blok doğu/ 2.kat
24.aile mahkemesi/B blok batı/ 3.kat
25.aile mahkemesi/B blok doğu/ 3.kat
26.aile mahkemesi/B blok doğu/ 3.kat
27.aile mahkemesi/B blok doğu/ 3.kat
28.aile mahkemesi/B blok doğu/ 2.kat
29.aile mahkemesi/B blok doğu/ 2.kat
1.asliye ceza mahkemesi/B blok doğu/ -1.kat
2.asliye ceza mahkemesi/B blok doğu/ -1.kat
3.asliye ceza mahkemesi/B blok doğu/ -1.kat
4.asliye ceza mahkemesi/B blok doğu/ -1.kat
5.asliye ceza mahkemesi/B blok doğu/ -1.kat
6.asliye ceza mahkemesi/B blok doğu/ -1.kat
7.asliye ceza mahkemesi/B blok doğu/ -1.kat
8.asliye ceza mahkemesi/B blok doğu/ -1.kat
9.asliye ceza mahkemesi/B blok doğu/ -1.kat
10.asliye ceza mahkemesi/B blok doğu/ -1.kat
11.asliye ceza mahkemesi/B blok doğu/ -1.kat
12.asliye ceza mahkemesi/B blok doğu/ -1.kat
13.asliye ceza mahkemesi/B blok doğu/ -1.kat
14.asliye ceza mahkemesi/B blok doğu/ -1.kat
15.asliye ceza mahkemesi/B blok doğu/ -1.kat
16.asliye ceza mahkemesi/B blok doğu/ -1.kat
17.asliye ceza mahkemesi/B blok doğu/ -1.kat
18.asliye ceza mahkemesi/B blok batı/ -1.kat
19.asliye ceza mahkemesi/B blok batı/ -1.kat
20.asliye ceza mahkemesi/B blok batı/ -1.kat
21.asliye ceza mahkemesi/B blok batı/ -1.kat
22.asliye ceza mahkemesi/B blok batı/ -1.kat
23.asliye ceza mahkemesi/B blok batı/ -1.kat
24.asliye ceza mahkemesi/B blok batı/ -1.kat
25.asliye ceza mahkemesi/B blok batı/ -1.kat
26.asliye ceza mahkemesi/B blok batı/ -1.kat
27.asliye ceza mahkemesi/B blok batı/ -2.kat
28.asliye ceza mahkemesi/B blok batı/ -2.kat
29.asliye ceza mahkemesi/B blok batı/ -2.kat
30.asliye ceza mahkemesi/B blok batı/ -2.kat
31.asliye ceza mahkemesi/B blok batı/ -2.kat
32.asliye ceza mahkemesi/B blok batı/ -2.kat
33.asliye ceza mahkemesi/B blok batı/ -2.kat
34.asliye ceza mahkemesi/B blok batı/ -2.kat
35.asliye ceza mahkemesi/B blok batı/ -2.kat
36.asliye ceza mahkemesi/B blok batı/ -2.kat
37.asliye ceza mahkemesi/B blok batı/ -2.kat
38.asliye ceza mahkemesi/B blok batı/ -2.kat
39.asliye ceza mahkemesi/B blok batı/ -2.kat
40.asliye ceza mahkemesi/B blok doğu/ 1.kat
41.asliye ceza mahkemesi/B blok doğu/ 1.kat
42.asliye ceza mahkemesi/B blok doğu/ 1.kat
43.asliye ceza mahkemesi/B blok doğu/ 1.kat
44.asliye ceza mahkemesi/B blok doğu/ 1.kat
45.asliye ceza mahkemesi/B blok doğu/ 1.kat
46.asliye ceza mahkemesi/B blok doğu/ 1.kat
47.asliye ceza mahkemesi/B blok doğu/ 1.kat
48.asliye ceza mahkemesi/B blok doğu/ 1.kat
49.asliye ceza mahkemesi/B blok doğu/ 1.kat
50.asliye ceza mahkemesi/B blok doğu/ 1.kat
51.asliye ceza mahkemesi/B blok doğu/ 1.kat
52.asliye ceza mahkemesi/B blok doğu/ 1.kat
53.asliye ceza mahkemesi/B blok doğu/ 1.kat
54.asliye ceza mahkemesi/B blok doğu/ 1.kat
55.asliye ceza mahkemesi/B blok doğu/ 1.kat
56.asliye ceza mahkemesi/B blok doğu/ 1.kat
57.asliye ceza mahkemesi/B blok batı/ 1.kat
58.asliye ceza mahkemesi/B blok batı/ 1.kat
59.asliye ceza mahkemesi/B blok batı/ 1.kat
60.asliye ceza mahkemesi/B blok batı/ 1.kat
61.asliye ceza mahkemesi/B blok batı/ 1.kat
62.asliye ceza mahkemesi/B blok batı/ 1.kat
63.asliye ceza mahkemesi/B blok batı/ 1.kat
64.asliye ceza mahkemesi/B blok batı/ 1.kat
65.asliye ceza mahkemesi/B blok batı/ 2.kat
66.asliye ceza mahkemesi/B blok batı/ 2.kat
67.asliye ceza mahkemesi/B blok batı/ 2.kat
68.asliye ceza mahkemesi/B blok batı/ 2.kat
69.asliye ceza mahkemesi/B blok batı/ 2.kat
70.asliye ceza mahkemesi/B blok doğu/ -1.kat
71.asliye ceza mahkemesi/B blok doğu/ -1.kat
72.asliye ceza mahkemesi/B blok doğu/ -1.kat
73.asliye ceza mahkemesi/B blok doğu/ -1.kat
74.asliye ceza mahkemesi/B blok doğu/ -1.kat
75.asliye ceza mahkemesi/B blok doğu/ -1.kat
76.asliye ceza mahkemesi/B blok doğu/ -1.kat
77.asliye ceza mahkemesi/B blok doğu/ -1.kat
78.asliye ceza mahkemesi/B blok batı/ -1.kat
79.asliye ceza mahkemesi/B blok batı/ -1.kat
80.asliye ceza mahkemesi/B blok batı/ -1.kat
81.asliye ceza mahkemesi/B blok batı/ -2.kat
82.asliye ceza mahkemesi/B blok batı/ -2.kat
83.asliye ceza mahkemesi/B blok batı/ -2.kat
84.asliye ceza mahkemesi/B blok doğu/ 1.kat
85.asliye ceza mahkemesi/B blok doğu/ 1.kat
86.asliye ceza mahkemesi/B blok doğu/ 1.kat
87.asliye ceza mahkemesi/B blok doğu/ 1.kat
88.asliye ceza mahkemesi/B blok doğu/ 1.kat
89.asliye ceza mahkemesi/B blok batı/ 1.kat
90.asliye ceza mahkemesi/B blok batı/ 1.kat
91.asliye ceza mahkemesi/B blok batı/ 2.kat
92.asliye ceza mahkemesi/B blok batı/ 2.kat
93.asliye ceza mahkemesi/B blok batı/ 2.kat
94.asliye ceza mahkemesi/B blok batı/ 2.kat
95.asliye ceza mahkemesi/B blok batı/ 2.kat
96.asliye ceza mahkemesi/B blok batı/ 2.kat
97.asliye ceza mahkemesi/B blok batı/ 2.kat
1.asliye hukuk mahkemesi/A blok batı/ 1.kat
1.kadastro mahkemesi/B blok doğu/ 2.kat
2.asliye hukuk mahkemesi/A blok batı/ 1.kat
2.kadastro mahkemesi/B blok doğu/ 2.kat
3.asliye hukuk mahkemesi/A blok batı/ 1.kat
4.asliye hukuk mahkemesi/A blok batı/ 1.kat
5.asliye hukuk mahkemesi/A blok batı/ 1.kat
6.asliye hukuk mahkemesi/A blok batı/ 1.kat
7.asliye hukuk mahkemesi/A blok batı/ 1.kat
8.asliye hukuk mahkemesi/A blok batı/ 1.kat
9.asliye hukuk mahkemesi/A blok batı/ 1.kat
10.asliye hukuk mahkemesi/A blok batı/ 1.kat
11.asliye hukuk mahkemesi/A blok batı/ 2.kat
12.asliye hukuk mahkemesi/A blok batı/ 2.kat
13.asliye hukuk mahkemesi/A blok batı/ 2.kat
14.asliye hukuk mahkemesi/A blok batı/ 2.kat
15.asliye hukuk mahkemesi/A blok batı/ 2.kat
16.asliye hukuk mahkemesi/A blok batı/ 2.kat
17.asliye hukuk mahkemesi/A blok batı/ 2.kat
18.asliye hukuk mahkemesi/A blok batı/ 2.kat
19.asliye hukuk mahkemesi/A blok batı/ 2.kat
20.asliye hukuk mahkemesi/A blok batı/ 2.kat
21.asliye hukuk mahkemesi/A blok batı/ 2.kat
22.asliye hukuk mahkemesi/A blok batı/ 2.kat
23.asliye hukuk mahkemesi/A blok batı/ 2.kat
24.asliye hukuk mahkemesi/A blok batı/ 2.kat
25.asliye hukuk mahkemesi/A blok doğu/ 2.kat
26.asliye hukuk mahkemesi/A blok doğu/ 2.kat
27.asliye hukuk mahkemesi/A blok doğu/ 2.kat
28.asliye hukuk mahkemesi/A blok doğu/ 2.kat
29.asliye hukuk mahkemesi/A blok doğu/ 2.kat
30.asliye hukuk mahkemesi/A blok doğu/ 2.kat
31.asliye hukuk mahkemesi/A blok doğu/ 2.kat
32.asliye hukuk mahkemesi/A blok doğu/ zemin kat
33.asliye hukuk mahkemesi/A blok batı/ 1.kat
34.asliye hukuk mahkemesi/A blok batı/ 1.kat
35.asliye hukuk mahkemesi/A blok batı/ 1.kat
36.asliye hukuk mahkemesi/A blok batı/ 1.kat
37.asliye hukuk mahkemesi/A blok batı/ 1.kat
38.asliye hukuk mahkemesi/A blok batı/ 1.kat
39.asliye hukuk mahkemesi/A blok batı/ 1.kat
40.asliye hukuk mahkemesi/A blok batı/ 2.kat
41.asliye hukuk mahkemesi/A blok batı/ 2.kat
42.asliye hukuk mahkemesi/A blok batı/ 2.kat
43.asliye hukuk mahkemesi/A blok batı/ 2.kat
44.asliye hukuk mahkemesi/A blok batı/ 2.kat
45.asliye hukuk mahkemesi/A blok batı/ 2.kat
46.asliye hukuk mahkemesi/A blok batı/ 2.kat
47.asliye hukuk mahkemesi/A blok batı/ 2.kat
48.asliye hukuk mahkemesi/A blok doğu/ 2.kat
49.asliye hukuk mahkemesi/A blok doğu/ 2.kat
50.asliye hukuk mahkemesi/A blok doğu/ 2.kat
51.asliye hukuk mahkemesi/A blok doğu/ 2.kat
52.asliye hukuk mahkemesi/A blok doğu/ 2.kat
53.asliye hukuk mahkemesi/A blok doğu/ 2.kat
1.asliye ticaret mahkemesi/A blok batı/ 3.kat
2.asliye ticaret mahkemesi/A blok batı/ 3.kat
3.asliye ticaret mahkemesi/A blok batı/ 3.kat
4.asliye ticaret mahkemesi/A blok batı/ 3.kat
5.asliye ticaret mahkemesi/A blok doğu/ 3.kat
6.asliye ticaret mahkemesi/A blok doğu/ 3.kat
7.asliye ticaret mahkemesi/A blok doğu/ 3.kat
8.asliye ticaret mahkemesi/A blok doğu/ 2.kat
9.asliye ticaret mahkemesi/A blok doğu/ 2.kat
10.asliye ticaret mahkemesi/A blok batı/ 2.kat
11.asliye ticaret mahkemesi/A blok batı/ 2.kat
12.asliye ticaret mahkemesi/A blok batı/ 2.kat
13.asliye ticaret mahkemesi/B blok batı/ -2.kat
1.çocuk mahkemesi/B blok batı/ -1.kat
2.çocuk mahkemesi/B blok batı/ -1.kat
3.çocuk mahkemesi/B blok batı/ -1.kat
4.çocuk mahkemesi/B blok batı/ -1.kat
5.çocuk mahkemesi/B blok batı/ -1.kat
6.çocuk mahkemesi/B blok batı/ -1.kat
7.çocuk mahkemesi/B blok batı/ -1.kat
1.çocuk ağır ceza mahkemesi/B blok batı/ -1.kat
2.çocuk ağır ceza mahkemesi/B blok batı/ -1.kat
1.fikri ve sınai haklar hukuk mahkemesi/B blok batı/ 2.kat
2.fikri ve sınai haklar hukuk mahkemesi/B blok batı/ 2.kat
3.fikri ve sınai haklar hukuk mahkemesi/B blok doğu/ 2.kat
4.fikri ve sınai haklar hukuk mahkemesi/B blok doğu/ 2.kat
1.fikri ve sınai haklar ceza mahkemesi/B blok doğu/ 2.kat
1.icra mahkemesi/A blok batı/ -1.kat
2.icra mahkemesi/A blok batı/ -1.kat
3.icra mahkemesi/A blok batı/ -1.kat
4.icra mahkemesi/A blok batı/ -1.kat
5.icra mahkemesi/A blok batı/ -1.kat
6.icra mahkemesi/A blok batı/ -1.kat
7.icra mahkemesi/A blok batı/ -1.kat
8.icra mahkemesi/A blok batı/ -1.kat
9.icra mahkemesi/A blok batı/ -1.kat
10.icra mahkemesi/A blok batı/ -1.kat
11.icra mahkemesi/A blok batı/ -1.kat
12.icra mahkemesi/A blok batı/ -1.kat
13.icra mahkemesi/A blok batı/ -1.kat
14.icra mahkemesi/A blok batı/ -1.kat
15.icra mahkemesi/A blok batı/ -1.kat
16.icra mahkemesi/A blok batı/ -1.kat
17.icra mahkemesi/A blok batı/ -1.kat
18.icra mahkemesi/A blok batı/ zemin kat
19.icra mahkemesi/A blok batı/ zemin kat
20.icra mahkemesi/A blok batı/ zemin kat
21.icra mahkemesi/A blok batı/ zemin kat
22.icra mahkemesi/A blok batı/ zemin kat
23.icra mahkemesi/A blok batı/ zemin kat
24.icra mahkemesi/A blok batı/ zemin kat
25.icra mahkemesi/B blok batı/ -2.kat
1.icra müdürlüğü/A blok batı/ -1.kat
2.icra müdürlüğü/A blok batı/ -1.kat
3.icra müdürlüğü/A blok batı/ -1.kat
4.icra müdürlüğü/A blok batı/ -1.kat
5.icra müdürlüğü/A blok batı/ -1.kat
6.icra müdürlüğü/A blok batı/ -1.kat
7.icra müdürlüğü/A blok batı/ -1.kat
8.icra müdürlüğü/A blok batı/ -1.kat
9.icra müdürlüğü/A blok batı/ -1.kat
10.icra müdürlüğü/A blok batı/ -1.kat
11.icra müdürlüğü/A blok batı/ -1.kat
12.icra müdürlüğü/A blok batı/ -1.kat
13.icra müdürlüğü/A blok batı/ -1.kat
14.icra müdürlüğü/A blok batı/ -1.kat
15.icra müdürlüğü/A blok batı/ -1.kat
16.icra müdürlüğü/A blok batı/ -1.kat
17.icra müdürlüğü/A blok batı/ -1.kat
18.icra müdürlüğü/A blok batı/ -1.kat
19.icra müdürlüğü/A blok batı/ -1.kat
20.icra müdürlüğü/A blok batı/ -1.kat
21.icra müdürlüğü/A blok batı/ -1.kat
22.icra müdürlüğü/A blok batı/ -1.kat
23.icra müdürlüğü/A blok batı/ -1.kat
24.icra müdürlüğü/A blok batı/ -1.kat
25.icra müdürlüğü/A blok batı/ -1.kat
1.iş mahkemesi/A blok doğu/ 1.kat
2.iş mahkemesi/A blok doğu/ 1.kat
3.iş mahkemesi/A blok doğu/ 1.kat
4.iş mahkemesi/A blok doğu/ 1.kat
5.iş mahkemesi/A blok doğu/ 1.kat
6.iş mahkemesi/A blok doğu/ 1.kat
7.iş mahkemesi/A blok doğu/ 1.kat
8.iş mahkemesi/A blok doğu/ 1.kat
9.iş mahkemesi/A blok doğu/ 1.kat
10.iş mahkemesi/A blok doğu/ 1.kat
11.iş mahkemesi/A blok doğu/ 1.kat
12.iş mahkemesi/A blok doğu/ 1.kat
13.iş mahkemesi/A blok doğu/ 1.kat
14.iş mahkemesi/A blok doğu/ 1.kat
15.iş mahkemesi/A blok doğu/ 1.kat
16.iş mahkemesi/A blok doğu/ 1.kat
17.iş mahkemesi/A blok doğu/ 1.kat
18.iş mahkemesi/A blok doğu/ 1.kat
19.iş mahkemesi/A blok doğu/ 1.kat
20.iş mahkemesi/A blok doğu/ 1.kat
21.iş mahkemesi/A blok doğu/ 1.kat
22.iş mahkemesi/A blok doğu/ 1.kat
23.iş mahkemesi/A blok doğu/ 1.kat
24.iş mahkemesi/A blok doğu/ 1.kat
25.iş mahkemesi/A blok doğu/ 1.kat
26.iş mahkemesi/A blok doğu/ 1.kat
27.iş mahkemesi/A blok doğu/ 1.kat
28.iş mahkemesi/A blok doğu/ 1.kat
29.iş mahkemesi/A blok doğu/ 1.kat
30.iş mahkemesi/A blok doğu/ 1.kat
31.iş mahkemesi/A blok doğu/ 1.kat
32.iş mahkemesi/A blok doğu/ 1.kat
33.iş mahkemesi/A blok doğu/ 1.kat
34.iş mahkemesi/A blok doğu/ 1.kat
35.iş mahkemesi/A blok doğu/ 1.kat
36.iş mahkemesi/A blok doğu/ 1.kat
37.iş mahkemesi/A blok doğu/ 1.kat
38.iş mahkemesi/A blok doğu/ 1.kat
39.iş mahkemesi/A blok doğu/ 1.kat
40.iş mahkemesi/A blok doğu/ 1.kat
41.iş mahkemesi/A blok doğu/ 1.kat
42.iş mahkemesi/A blok doğu/ 1.kat
43.iş mahkemesi/A blok doğu/ 1.kat
44.iş mahkemesi/A blok doğu/ 1.kat
45.iş mahkemesi/A blok doğu/ 1.kat
46.iş mahkemesi/A blok doğu/ 1.kat
47.iş mahkemesi/A blok doğu/ 1.kat
48.iş mahkemesi/A blok doğu/ 1.kat
49.iş mahkemesi/A blok doğu/ 1.kat
50.iş mahkemesi/A blok doğu/ 1.kat
51.iş mahkemesi/A blok doğu/ 1.kat
52.iş mahkemesi/A blok doğu/ 1.kat
53.iş mahkemesi/A blok doğu/ 1.kat
54.iş mahkemesi/A blok doğu/ 1.kat
55.iş mahkemesi/A blok doğu/ 1.kat
56.iş mahkemesi/A blok doğu/ 1.kat
57.iş mahkemesi/A blok doğu/ 1.kat
58.iş mahkemesi/A blok doğu/ 1.kat
59.iş mahkemesi/A blok doğu/ 1.kat
60.iş mahkemesi/A blok doğu/ 1.kat
61.iş mahkemesi/A blok doğu/ zemin kat
1.sulh ceza hakimliği/B blok batı/ -1.kat
2.sulh ceza hakimliği/B blok batı/ -1.kat
3.sulh ceza hakimliği/B blok batı/ -1.kat
4.sulh ceza hakimliği/B blok batı/ -1.kat
5.sulh ceza hakimliği/B blok batı/ -1.kat
6.sulh ceza hakimliği/B blok batı/ -1.kat
7.sulh ceza hakimliği/B blok batı/ -1.kat
8.sulh ceza hakimliği/B blok batı/ -1.kat
9.sulh ceza hakimliği/B blok batı/ -1.kat
10.sulh ceza hakimliği/B blok batı/ -1.kat
1.sulh hukuk mahkemesi/A blok doğu/ zemin kat
2.sulh hukuk mahkemesi/A blok doğu/ zemin kat
3.sulh hukuk mahkemesi/A blok doğu/ zemin kat
4.sulh hukuk mahkemesi/A blok doğu/ zemin kat
5.sulh hukuk mahkemesi/A blok doğu/ zemin kat
6.sulh hukuk mahkemesi/A blok doğu/ zemin kat
7.sulh hukuk mahkemesi/A blok doğu/ zemin kat
8.sulh hukuk mahkemesi/A blok doğu/ zemin kat
9.sulh hukuk mahkemesi/A blok doğu/ zemin kat
10.sulh hukuk mahkemesi/A blok doğu/ zemin kat
11.sulh hukuk mahkemesi/A blok doğu/ zemin kat
12.sulh hukuk mahkemesi/A blok doğu/ zemin kat
13.sulh hukuk mahkemesi/A blok doğu/ zemin kat
14.sulh hukuk mahkemesi/A blok doğu/ zemin kat
15.sulh hukuk mahkemesi/A blok doğu/ zemin kat
16.sulh hukuk mahkemesi/A blok doğu/ zemin kat
17.sulh hukuk mahkemesi/A blok doğu/ zemin kat
18.sulh hukuk mahkemesi/A blok doğu/ zemin kat
19.sulh hukuk mahkemesi/A blok doğu/ zemin kat
20.sulh hukuk mahkemesi/A blok doğu/ zemin kat
21.sulh hukuk mahkemesi/A blok doğu/ zemin kat
22.sulh hukuk mahkemesi/A blok doğu/ zemin kat
23.sulh hukuk mahkemesi/A blok doğu/ zemin kat
24.sulh hukuk mahkemesi/A blok doğu/ zemin kat
25.sulh hukuk mahkemesi/A blok doğu/ zemin kat
26.sulh hukuk mahkemesi/A blok doğu/ zemin kat
27.sulh hukuk mahkemesi/A blok doğu/ zemin kat
28.sulh hukuk mahkemesi/A blok doğu/ zemin kat
29.sulh hukuk mahkemesi/A blok doğu/ zemin kat
30.sulh hukuk mahkemesi/A blok doğu/ zemin kat
31.sulh hukuk mahkemesi/A blok doğu/ zemin kat
32.sulh hukuk mahkemesi/A blok doğu/ zemin kat
33.sulh hukuk mahkemesi/A blok doğu/ zemin kat
34.sulh hukuk mahkemesi/A blok doğu/ zemin kat
35.sulh hukuk mahkemesi/A blok doğu/ zemin kat
36.sulh hukuk mahkemesi/A blok doğu/ zemin kat
37.sulh hukuk mahkemesi/A blok doğu/ zemin kat
38.sulh hukuk mahkemesi/A blok doğu/ zemin kat
39.sulh hukuk mahkemesi/A blok doğu/ zemin kat
40.sulh hukuk mahkemesi/A blok doğu/ zemin kat
41.sulh hukuk mahkemesi/A blok doğu/ zemin kat
42.sulh hukuk mahkemesi/A blok doğu/ zemin kat
43.sulh hukuk mahkemesi/A blok doğu/ zemin kat
44.sulh hukuk mahkemesi/A blok doğu/ zemin kat
45.sulh hukuk mahkemesi/B blok batı/ -1.kat
46.sulh hukuk mahkemesi/B blok batı/ -1.kat
47.sulh hukuk mahkemesi/B blok batı/ -1.kat
48.sulh hukuk mahkemesi/B blok batı/ -1.kat
49.sulh hukuk mahkemesi/B blok batı/ -1.kat
1.tüketici mahkemesi/B blok doğu/ 2.kat
2.tüketici mahkemesi/B blok doğu/ 2.kat
3.tüketici mahkemesi/B blok doğu/ 2.kat
4.tüketici mahkemesi/B blok doğu/ 2.kat
5.tüketici mahkemesi/B blok doğu/ 2.kat
6.tüketici mahkemesi/B blok doğu/ 2.kat
7.tüketici mahkemesi/B blok doğu/ 2.kat
8.tüketici mahkemesi/B blok doğu/ 2.kat
9.tüketici mahkemesi/B blok doğu/ 2.kat
10.tüketici mahkemesi/B blok doğu/ 2.kat
11.tüketici mahkemesi/B blok doğu/ 2.kat
12.tüketici mahkemesi/B blok doğu/ 2.kat
13.tüketici mahkemesi/B blok doğu/ 2.kat
14.tüketici mahkemesi/B blok doğu/ 2.kat''';

String toTitle(String text) {
  return text.trim().split(' ').map((w) {
    if (w.contains('.')) {
      final p = w.split('.');
      if (p.length > 1 && p[1].isNotEmpty) {
        return '${p[0]}.${p[1][0].toUpperCase()}${p[1].substring(1)}';
      }
    }
    if (w.isEmpty) return '';
    return '${w[0].toUpperCase()}${w.substring(1)}';
  }).join(' ');
}

int getFloorNum(String f) {
  final fl = f.toLowerCase();
  if (fl.contains('zemin')) return 0;
  if (fl.contains('-4')) return -4;
  if (fl.contains('-3')) return -3;
  if (fl.contains('-2')) return -2;
  if (fl.contains('-1')) return -1;
  if (fl.contains('1.')) return 1;
  if (fl.contains('2.')) return 2;
  if (fl.contains('3.')) return 3;
  if (fl.contains('4.')) return 4;
  return 0;
}

String getCategory(String name) {
  final n = name.toLowerCase();
  if (n.contains('icra müdürlüğü')) return 'İcra Daireleri';
  if (n.contains('hakimliği')) return 'Sulh Ceza Hakimlikleri';
  if (n.contains('ağır ceza')) return 'Ağır Ceza Mahkemeleri';
  if (n.contains('asliye ceza')) return 'Asliye Ceza Mahkemeleri';
  if (n.contains('aile')) return 'Aile Mahkemeleri';
  if (n.contains('asliye hukuk')) return 'Asliye Hukuk Mahkemeleri';
  if (n.contains('iş mahkemesi')) return 'İş Mahkemeleri';
  if (n.contains('sulh hukuk')) return 'Sulh Hukuk Mahkemeleri';
  if (n.contains('ticaret')) return 'Ticaret Mahkemeleri';
  if (n.contains('çocuk')) return 'Çocuk Mahkemeleri';
  if (n.contains('tüketici')) return 'Tüketici Mahkemeleri';
  if (n.contains('icra mahkemesi')) return 'İcra Mahkemeleri';
  return 'Mahkemeler';
}

void main() {
  final lines = rawData.trim().split('\n').where((l) => l.trim().isNotEmpty).toList();
  final buffer = StringBuffer();
  buffer.writeln("import '../models/adliye_unit.dart';");
  buffer.writeln();
  buffer.writeln("class CourtsData {");
  buffer.writeln("  static const List<AdliyeUnit> courtUnits = [");

  for (int i = 0; i < lines.length; i++) {
    final parts = lines[i].split('/');
    final nameRaw = parts[0].trim();
    final name = toTitle(nameRaw);
    final blockRaw = parts.length > 1 ? parts[1].trim() : '';
    final floorRaw = parts.length > 2 ? parts[2].trim() : '';

    String block = 'B BLOK';
    String wing = '';
    final bu = blockRaw.toUpperCase();
    if (bu.contains('A BLOK')) {
      block = 'A BLOK';
    } else if (bu.contains('B BLOK')) {
      block = 'B BLOK';
    } else if (bu.contains('C BLOK')) {
      block = 'C BLOK';
    }

    if (bu.contains('BATI') || blockRaw.toLowerCase().contains('batı')) {
      wing = 'Batı';
    } else if (bu.contains('DOĞU') || blockRaw.toLowerCase().contains('doğu')) {
      wing = 'Doğu';
    }

    final fullBlock = wing.isNotEmpty ? '$block $wing' : block;
    final floor = getFloorNum(floorRaw);
    final cat = getCategory(name);
    final rnPrefix = block.startsWith('A') ? 'A' : 'B';
    final flStr = floor < 0 ? 'B${floor.abs()}' : '$floor';
    final rn = '$rnPrefix-$flStr-${100 + (i % 80)}';

    buffer.writeln("    AdliyeUnit(");
    buffer.writeln("      id: 'c_${i + 1}',");
    buffer.writeln("      name: '$name',");
    buffer.writeln("      block: '$fullBlock',");
    buffer.writeln("      floor: $floor,");
    buffer.writeln("      category: '$cat',");
    buffer.writeln("      description: '$name Duruşma Salonu ve Kalemi',");
    buffer.writeln("      roomNumber: '$rn',");
    buffer.writeln("      mapX: 0.5,");
    buffer.writeln("      mapY: 0.5,");
    buffer.writeln("    ),");
  }

  buffer.writeln("  ];");
  buffer.writeln("}");

  File('C:/Users/Offic/Desktop/adliyerehberi/lib/data/courts_data.dart').writeAsStringSync(buffer.toString());
  print('Generated ${lines.length} court units in courts_data.dart');
}
