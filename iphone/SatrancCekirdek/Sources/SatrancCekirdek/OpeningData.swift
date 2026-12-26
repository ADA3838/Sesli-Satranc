// Kendiliğinden üretildi (acilislar.py). Kaynak: github.com/lichess-org/chess-openings (CC0).
// Her satır sekmeyle ayrılır: konum, açılış ailesi, tam ad.
let openingData = """
1nbqkb1r/1ppp1ppp/4pn2/1P6/8/8/2PPPPPP/BN1QKBNR b Kk	Polonya Açılışı	Polonya Açılışı, Rooks Swap Devam Yolu
1r1q1rk1/pp1bppbp/2np1np1/8/2BNP3/2N1BP2/PPPQ2PP/2KR3R w -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Chinese Ejderha
1r1qkbnr/pppnpppp/3p4/8/2PP2b1/1Q3N2/PP2PPPP/RNB1KB1R w KQk	Zukertort Açılışı	Zukertort Açılışı, Wade Savunması, Chigorin Plan
1rb1kbnr/pp1p1ppp/3P1qn1/1N6/5P2/8/PPP3PP/R1BQKB1R w KQk	Dört At Açılışı	Dört At Açılışı, Halloween Gambiti, Plasma Varyantı
1rb2rk1/pp3ppp/5q2/3P4/1n6/2P1Q3/PP3PPP/RN2KB1R w KQ	İskoç Açılışı	İskoç Açılışı, Gottschall Varyantı
1rbq1rk1/1pp1ppbp/p1np1np1/8/2PPP3/2N1BP2/PP1QN1PP/R3KB1R w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Panno Ana Devam Yolu
1rbq1rk1/2p1ppbp/p1np1np1/1p6/2PP4/2N1B1PP/PP1NPPB1/R2Q1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Panno Varyantı, Korchnoi Devam Yolu
1rbq1rk1/4pp1p/p2p1npb/n1pP4/2P5/2N3P1/PBQNPPBP/R4RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Panno Varyantı, Donner Devam Yolu
1rbq1rk1/ppp1ppbp/2np1np1/8/2PPP3/2N1BP2/PP2N1PP/R2QKB1R w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Ruban Varyantı
1rbqkb1r/p4ppp/2p2n2/nB2p1N1/8/5Q2/PPPP1PPP/RNB1K2R w KQk	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Colman Varyantı
2bqkbnr/r4ppp/p1npp3/1p6/4P3/1BN2N2/PP2QPPP/R1B2RK1 w k	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Chicago Savunması
2kr3r/ppp2ppp/1bn1bPq1/6N1/2ppNPP1/8/PPP4P/R1BQR1K1 w -	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Max Lange Atağı, Berger Varyantı
2kr3r/pppqbppp/1nn1p3/4Pb2/2PP4/2N1BN2/PP2B1PP/R2Q1RK1 w -	Alekhine Savunması	Alekhine Savunması, Dört Piyon Atağı, Tartakower Varyantı
2rq1rk1/pp1bppbp/2np1np1/8/2BNP3/2N1BP2/PPPQ2PP/2KR3R w -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Old Devam Yolu
2rq1rk1/pp1bppbp/3p1np1/8/3BP3/1BN2P2/PPPQ2PP/2KR3R b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Topalov Varyantı
5rk1/5ppp/p1pbr3/1p1n3q/P2P2b1/1BPQB1P1/1P1N1P1P/R3R1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Marshall Atağı, Ana Devam Yolu, Spassky Varyantı
N1bk1b1r/p2pq2p/1pnn2p1/3Qpp2/8/1B6/PPPP1PPP/R1B1K1NR w KQ	Viyana Açılışı	Viyana Açılışı, Stanley Varyantı, Frankenstein-Dracula Varyantı
q3kbnr/p1pnpppp/8/8/2Pp2b1/8/PP1PPP1P/RNBQK1NR w KQk	Grob Açılışı	Grob Açılışı, Grob Gambiti, Fritz Gambiti, Romford Karşı Gambiti
r1b1k1nr/1pp2ppp/p1pb4/8/3NP3/8/PPP2PPP/RNB1K2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı, Alekhine Varyantı
r1b1k1nr/1pqp1ppp/p1nbp3/8/2B1P3/2N2N2/PP2QPPP/R1B2RK1 w kq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Larsen Savunması
r1b1k1nr/pp3ppp/2n5/3qp3/1b1P4/2N2N2/PP2BPPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Barmen Savunması, Milner-Barry Atağı
r1b1k1nr/ppp2ppp/2n5/3q4/3p4/2B1P3/PP2NPPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması, Değişim Varyantı, Costa Devam Yolu
r1b1k1nr/ppp2ppp/2n5/q3P3/1b6/2N2N2/PPPB1PPP/R2QKB1R b KQkq	İskandinav Savunması	İskandinav Savunması, Anderssen Counterattack, Ortodoks Atağı
r1b1k1nr/pppp1ppp/1b6/nP2N1q1/2B1P3/8/P1PP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Reddedilen Evans Gambiti, Hirschbach Varyantı
r1b1k1nr/pppp1ppp/2N2q2/2b5/4P3/8/PPP2PPP/RNBQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Klasik Varyant, Intermezzo Varyantı
r1b1k1nr/pppp1ppp/2n2q2/1Nb5/4P3/4B3/PPP2PPP/RN1QKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Blumenfeld Atağı
r1b1k1nr/pppp1ppp/2n2q2/2bNp3/2B1P1Q1/8/PPPP1PPP/R1B1K1NR b KQkq	Viyana Açılışı	Viyana Açılışı, Stanley Varyantı, Meitner-Mieses Gambiti
r1b1k1nr/pppp1ppp/2n3q1/2b5/3NP3/2P1B3/PP3PPP/RN1QKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Klasik Varyant, Millennium Varyantı
r1b1k1nr/pppp1ppp/2n5/1N6/1b2P2q/8/PPPB1PPP/RN1QKB1R b KQkq	İskoç Açılışı	İskoç Açılışı
r1b1k1nr/pppp1ppp/2n5/8/1b1NP2q/2N5/PPP2PPP/R1BQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Modern Savunma
r1b1k1nr/ppppqppp/1bn5/4p1B1/2BPP3/2P2N2/PP3PPP/RN1QK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Mestel Varyantı
r1b1k1nr/ppppqppp/1bn5/4p3/2BPP3/2P2N2/PP3PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Center Holding Varyantı
r1b1k1nr/ppppqppp/2n5/1Bb1p3/4P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Klasik Savunma, Boden Varyantı
r1b1k1nr/ppppqppp/2n5/2b1p3/2B1P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Kapalı Varyantı
r1b1k1nr/pppq1ppp/1b6/n3N3/2B1P3/BQP5/P4PPP/RN3RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Levenfish Varyantı
r1b1k2r/1pp1qppp/pbnp1n2/4p3/P1BPP3/2P2N1P/1P3PP1/RNBQR1K1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Tarrasch Varyantı
r1b1k2r/1pq1bppp/p1nppn2/8/P2NPP2/2N5/1PP1B1PP/R1BQ1R1K b kq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Klasik Varyant, Paulsen Varyantı
r1b1k2r/1pqnbppp/p2ppn2/6B1/3NPP2/2N2Q2/PPP3PP/2KR1B1R w kq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Ana Devam Yolu
r1b1k2r/2q1bppp/p2p1n2/npp1p3/P2PP3/2P2N2/1PB2PPP/RNBQR1K1 b kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Balla Varyantı
r1b1k2r/p1q2pp1/2pb1n1p/n3N3/3Pp3/8/PPPBBPPP/RN1QK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Knorre Varyantı
r1b1k2r/pp1n1ppp/2p1pn2/q2p2B1/1bPP4/2N1P3/PPQN1PPP/R3KB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Cambridge Springs Savunması, Bogoljubow Varyantı
r1b1k2r/pp2nppp/2n1p3/q1ppP3/3P4/P1P2N2/2PB1PPP/R2QKB1R w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
r1b1k2r/pp2nppp/2n1p3/q1ppP3/P2P4/2P2N2/2PB1PPP/R2QKB1R b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
r1b1k2r/pp2nppp/2n1p3/q1ppP3/P2P4/2P2N2/2PQ1PPP/R1B1KB1R b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
r1b1k2r/pp2nppp/2n1p3/q2pP3/P1pP4/2P2N2/2PB1PPP/R2QKB1R w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
r1b1k2r/ppp1qppp/5n2/4p1B1/2BnP3/2N5/PPP3PP/R2Q1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano, Holzhausen Atağı
r1b1k2r/ppp2ppp/2N5/1B1pP3/4n2q/8/PPP2bPP/RNBQ1K1R w kq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Keidansky Varyantı
r1b1k2r/ppppnp1p/2n4b/4q3/2B2p2/2NP1Q2/PPPB2PP/4RRK1 b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Double Muzio Gambiti, Paulsen Savunması
r1b1k2r/ppppnppp/2n2q2/1Bb5/3NP3/2P1B3/PP3PPP/RN1QK2R b KQkq	İskoç Açılışı	İskoç Açılışı, Paulsen Atağı
r1b1k2r/ppppnppp/2n2q2/2b5/3NP3/2P1B3/PP1Q1PPP/RN2KB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Klasik Varyant, Blackburne Atağı
r1b1k2r/ppppnppp/2n2q2/2b5/4P3/2P1B3/PPN2PPP/RN1QKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Meitner Varyantı
r1b1k2r/ppppnppp/2n3q1/b3P3/2B5/1QN2N2/P4PPP/R1BR2K1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Compromised Savunması, Potter Varyantı
r1b1k2r/ppppnppp/2n3q1/b3P3/2B5/BQN2N2/P4PPP/R4RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Compromised Savunması, Ana Devam Yolu
r1b1k2r/ppppqppp/2n2n2/4N3/1b1PP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Dört At Açılışı	Dört At Açılışı, İskoç Varyantı, Krause Gambiti, Leonhardt Savunması
r1b1kb1r/1p3ppp/p2qpn2/8/2BN4/8/PPP2PPP/R1BQ1RK1 w kq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Chistyakov Savunması, Modern Devam Yolu
r1b1kb1r/1pq2ppp/p1nppn2/8/3NPP2/2N1B3/PPP1B1PP/R2Q1RK1 b kq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Klasik Varyant, Paulsen Varyantı
r1b1kb1r/1pq2ppp/p1nppn2/8/3NPP2/2N5/PPP1B1PP/R1BQ1RK1 w kq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Klasik Varyant, Paulsen Varyantı
r1b1kb1r/p1q2pp1/2p2n1p/n3N3/4p3/8/PPPPBPPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Polerio Savunması, Göring Varyantı
r1b1kb1r/p1q2ppp/2p2n2/n3p1N1/8/3B1Q2/PPPP1PPP/RNB1K2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Paoli Varyantı
r1b1kb1r/pp1n1ppp/2p1p3/q2n2B1/3P4/2N1PN2/PP3PPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Cambridge Springs Savunması, Yugoslav Varyantı
r1b1kb1r/pp1n1ppp/2p1pB2/q2p4/2PP4/2N1PN2/PP3PPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Cambridge Springs Savunması, Capablanca Varyantı
r1b1kb1r/pp1n1ppp/2p1pn2/q2P2B1/3P4/2N1PN2/PP3PPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Cambridge Springs Savunması
r1b1kb1r/pp1n1ppp/2p1pn2/q2p2B1/2PP4/2N1PN2/PP3PPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Cambridge Springs Savunması
r1b1kb1r/pp1n1ppp/2p1pn2/q2p4/2PP4/2N2N2/PP1BPPPP/2RQKB1R b Kkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Rochlin Varyantı
r1b1kb1r/pp1n1ppp/2p1pn2/q5B1/2pP4/2N1P3/PP1N1PPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Cambridge Springs Savunması, Rubinstein Varyantı
r1b1kb1r/pp1p1ppp/1qn1pn2/8/2PN4/2N3P1/PP2PP1P/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Anti-Benoni Varyantı, Geller Varyantı
r1b1kb1r/pp2pppp/1qn2n2/3p2B1/2PP4/2N5/PP3PPP/R2QKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı, Modern Savunma, Reifir-Spielmann Devam Yolu
r1b1kb1r/pp2pppp/1qnp1n2/8/2BNP3/2N5/PPP2PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Klasik Varyant, Anti-Sozin Varyantı
r1b1kb1r/pp2pppp/2n2n2/q2p2B1/2PP4/2N5/PP3PPP/R2QKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı, Modern Savunma, Czerniak Devam Yolu
r1b1kb1r/pp2pppp/2np4/q2P4/8/2P2N2/P3BPPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Gecikmiş Alapin Varyantı, Basman-Palatnik Double Gambiti
r1b1kb1r/pp3ppp/1qn1p2n/2ppP3/3P4/P1P2N2/1P3PPP/RNBQKB1R w KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Lputian Varyantı
r1b1kb1r/pp3ppp/1qnppn2/6B1/3NP3/2N5/PPPQ1PPP/R3KB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Ivanov Varyantı
r1b1kb1r/ppp2ppp/2n5/3q4/3pn3/2N2N2/PPP2PPP/R1BQR1K1 b kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Anderssen Atağı
r1b1kb1r/ppppqppp/5n2/1B2N3/3nPP2/2N5/PPPP2PP/R1BQK2R b KQkq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Rubinstein Varyantı
r1b1kb1r/ppqp1ppp/2n1p3/8/2B1P1n1/2N2N2/PP2QPPP/R1B2RK1 w kq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Siberian Varyantı, Siberian Tuzağı
r1b1kb1r/ppqppp1p/1nn5/4P1p1/2p5/2P2N2/PPBPQPPP/RNB1K2R w KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Stoltz Atağı, Ivanchuk Devam Yolu
r1b1kbnr/1pp2ppp/p1pq4/4p3/4P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı, Bronstein Varyantı
r1b1kbnr/1pqp1ppp/p1n1p3/8/3NP3/2N1B3/PPP1BPPP/R2QK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı, Bastrikov Varyantı
r1b1kbnr/p1pp1ppp/1pn5/8/3PPp1q/2N5/PPP1K1PP/R1BQ1BNR w kq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Steinitz Gambiti, Fraser-Minckwitz Savunması
r1b1kbnr/pp1ppppp/1qn5/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Godiva Varyantı
r1b1kbnr/pp1qpppp/2np4/1B6/3QP3/5N2/PPP2PPP/RNB1K2R w KQkq	Sicilya Savunması	Sicilya Savunması, Chekhover Varyantı, Zaitsev Savunması
r1b1kbnr/pp2pppp/2n5/2pq4/3P4/2P2N2/PP3PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Barmen Savunması
r1b1kbnr/pp3ppp/1qn1p3/2ppP3/3P4/2PB1N2/PP3PPP/RNBQK2R b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Milner-Barry Gambiti
r1b1kbnr/pp3ppp/1qn1p3/2ppP3/3P4/P1P2N2/1P3PPP/RNBQKB1R b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Ana Devam Yolu
r1b1kbnr/pp3ppp/1qn1p3/3pP3/3p4/2PB1N2/PP3PPP/RNBQ1RK1 b kq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Milner-Barry Gambiti, Hector Varyantı
r1b1kbnr/pp3ppp/2n1q3/4p3/1pP5/P4N2/1B1P1PPP/RN1QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti, Romanian Savunması
r1b1kbnr/ppp1pppp/2n5/3q4/3P4/2N5/PPP2PPP/R1BQKBNR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Değişim Varyantı, Marshall Gambiti
r1b1kbnr/ppp1pppp/2n5/3q4/3P4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması, Değişim Varyantı
r1b1kbnr/ppp1pppp/2n5/3q4/3P4/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Değişim Varyantı
r1b1kbnr/ppp1qppp/2n5/4P3/2Pp4/5N2/PP1NPPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Balogh Varyantı
r1b1kbnr/ppp2ppp/2N5/1B1p2q1/4P3/8/PPPP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Spanish Karşı Gambiti, Harding Gambiti
r1b1kbnr/ppp2ppp/2n5/1B1pN1q1/4P3/8/PPPP1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Spanish Karşı Gambiti, Harding Karşı Gambiti, Fricke Gambiti
r1b1kbnr/ppp2ppp/2n5/1B1qN3/Q3p3/2P5/PP1P1PPP/RNB1K2R b KQkq	Ponziani Açılışı	Ponziani Açılışı, Spanish Varyantı, Harrwitz Atağı, Nikitin Gambiti
r1b1kbnr/ppp2ppp/2n5/3p4/3PPp1q/2N5/PPP1K1PP/R1BQ1BNR w kq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Steinitz Gambiti, Zukertort Savunması
r1b1kbnr/ppp2ppp/2np4/8/3PPp1q/2N5/PPP1K1PP/R1BQ1BNR w kq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Steinitz Gambiti, Paulsen Savunması
r1b1kbnr/ppp3pp/2N5/1B1q4/4p3/8/PPPP1PPP/R1BQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Schliemann Savunması, Möhring Varyantı
r1b1kbnr/ppp3pp/2N5/1B4q1/4p3/8/PPPP1PPP/R1BQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Schliemann Savunması, Klasik Varyant
r1b1kbnr/pppp1p1p/2n5/4N3/2B1Pppq/8/PPPP2PP/RNBQ1K1R w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Salvio Gambiti, Viennese Varyantı
r1b1kbnr/pppp1p1p/2n5/6p1/3PPp1q/2N5/PPP1K1PP/R1BQ1BNR w kq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Steinitz Gambiti, Sörensen Savunması
r1b1kbnr/pppp1p1p/5q2/4n3/2B1PQ2/2N5/PPPP2PP/R1B2RK1 w kq	Viyana Açılışı	Viyana Açılışı, Hamppe-Muzio, Dubois Varyantı
r1b1kbnr/pppp1ppp/2n5/1N6/4P2q/8/PPP2PPP/RNBQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Horwitz Atağı
r1b1kbnr/pppp1ppp/2n5/4P3/4P2q/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı, Herford Gambiti
r1b1kbnr/pppp1ppp/2n5/5N2/4P2q/8/PPP2PPP/RNBQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Paulsen Varyantı
r1b1kbnr/pppp1ppp/2n5/8/2B1Pp1q/8/PPPP2PP/RNBQ1KNR w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Boden Varyantı
r1b1kbnr/pppp1ppp/2n5/8/3NP2q/2N5/PPP2PPP/R1BQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Steinitz Varyantı
r1b1kbnr/pppp1ppp/2n5/8/3NP2q/4B3/PPP2PPP/RN1QKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Braune Varyantı
r1b1kbnr/pppp1ppp/2n5/8/3NP2q/8/PPP2PPP/RNBQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Steinitz Varyantı
r1b1kbnr/pppp1ppp/2n5/8/3PPp1q/2N5/PPP1K1PP/R1BQ1BNR b kq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Steinitz Gambiti, Ana Devam Yolu
r1b1kbnr/pppp1ppp/2n5/8/4P2q/5N2/PPP2PPP/RNBQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Fraser Varyantı
r1b1kbnr/ppppqppp/2n5/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Vinogradov Varyantı
r1b1kbnr/ppppqppp/2n5/3QP3/8/5N2/PPP1PPPP/RNB1KB1R b KQkq	Englund Gambiti	Englund Gambiti, Stockholm Varyantı
r1b1kbnr/ppppqppp/2n5/4P3/8/5N2/PPP1PPPP/RNBQKB1R w KQkq	Englund Gambiti	Englund Gambiti, Ana Devam Yolu
r1b1kbnr/ppqp1ppp/2n1p3/8/2B1P3/2N2N2/PP3PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Siberian Varyantı
r1b1kbnr/ppqp1ppp/2n1p3/8/3NP3/2N1B3/PPP2PPP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı, Bastrikov Varyantı, İngiliz Atağı
r1b1kbnr/ppqp1ppp/2n1p3/8/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı, Bastrikov Varyantı
r1b1kbnr/ppqppppp/2n5/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Flohr Varyantı
r1b2rk1/1pq1bppp/p1nppn2/8/3NPP2/2N1B3/PPP1B1PP/R3QRK1 w -	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Klasik Ana Devam Yolu
r1b2rk1/2q1bppp/p1np1n2/1pP1p3/4P3/2P2N1P/PPBN1PP1/R1BQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Chigorin Savunması
r1b2rk1/2q1bppp/p1np1n2/1pp1p3/3PP3/2P2N1P/PPBN1PP1/R1BQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Chigorin Savunması
r1b2rk1/2q1bppp/p1pp1n2/np2p3/3PP3/2P2N1P/PPB2PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Rossolimo Savunması
r1b2rk1/2q1bppp/p2p1n2/np2p3/3PP3/5N1P/PPBN1PP1/R1BQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Chigorin Savunması, Panov Sistemi
r1b2rk1/2q1bppp/p2p1n2/npp1p3/3PP3/2P2N1P/PPB2PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Chigorin Savunması
r1b2rk1/5ppp/p1pb4/1p1n4/3P4/1BP3Pq/PP3P1P/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Marshall Atağı, Modern Ana Devam Yolu
r1b2rk1/pp1n1ppp/2p1pn2/q2p4/1bPP3B/2N1P3/PPQN1PPP/R3KB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Cambridge Springs Savunması, Argentine Varyantı
r1b2rk1/pp1nqppp/2n1p3/3pP3/2pP1P2/2N2N2/PPPQ2PP/2KR1B1R w -	Fransız Savunması	Fransız Savunması, Klasik Varyant, Stahlberg Varyantı
r1b2rk1/pp1nqppp/2p1p3/3n4/2BP4/2N1PN2/PP3PPP/2RQ1RK1 b -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Ana Devam Yolu
r1b2rk1/pp1nqppp/2p1p3/3n4/2BP4/2N1PN2/PP3PPP/2RQK2R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Bd3 Devam Yolu
r1b2rk1/pp1nqppp/2p1p3/3n4/2BPN3/4PN2/PP3PPP/2RQK2R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Alekhine Varyantı
r1b2rk1/pp1nqppp/2p5/4p3/2BP4/2R1PN2/PP3PPP/1Q3RK1 b -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Klasik Varyant
r1b2rk1/pp1nqppp/2p5/4p3/2BP4/2R1PN2/PP3PPP/3Q1RK1 w -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Klasik Varyant
r1b2rk1/pp1nqppp/2p5/4p3/2BP4/2R1PN2/PPQ2PPP/5RK1 b -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Klasik Varyant
r1b2rk1/pp1nqppp/2pbpn2/3p4/2PP4/1PNBPN2/PBQ2PPP/R3K2R b KQ	Semi-Slav Savunması	Semi-Slav Savunması, Chigorin Savunması
r1b2rk1/pp2nppp/2pq1n2/3pp1B1/1b2P2N/1BNP4/PPP2PPP/R2Q1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Simetrik Varyant, Blake Varyantı
r1b2rk1/pp2ppbp/1qnp1np1/4P3/3N1P2/2N1B3/PPP1B1PP/R2Q1RK1 b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Zollner Gambiti
r1b2rk1/pp2qppp/2n1pn2/2bp4/2P1P3/2NB1N2/PP2QPPP/R1B2RK1 b -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Levenfish Varyantı
r1b2rk1/pp3ppp/2n1pn2/q1bp4/2P2B2/P1N1PN2/1PQ2PPP/2KR1B1R b -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Harrwitz Atağı
r1b2rk1/pp3ppp/2n1pn2/q1bp4/2P2B2/P1N1PN2/1PQ2PPP/3RKB1R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Harrwitz Atağı
r1b2rk1/pp3ppp/2p5/4q3/2B5/2R1P3/PP3PPP/3Q1RK1 w -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Klasik Varyant
r1b2rk1/ppp1qppp/2n2n2/1B1pp3/1b2P3/3P1N2/PPP1NPPP/R1BQ1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Alatortsev Varyantı
r1b2rk1/ppp1qppp/2np1n2/1B2p1B1/4P3/2PP1N2/P1P2PPP/R2Q1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Simetrik Varyant, Metger Unpin
r1b2rk1/ppq2ppp/2n1pn2/2p5/2BP4/P1P1PN2/2Q2PPP/R1B2RK1 b -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Bernstein Savunması
r1b3nr/ppppkBpp/1b6/nP2N1qQ/4P3/8/P1PP1PPP/RNB1K2R b KQ	İtalyan Açılışı	İtalyan Açılışı, Reddedilen Evans Gambiti, Vasquez Varyantı
r1b3r1/ppp2k1p/1b6/nP2B1q1/3PP3/8/P1PN1PPP/R2QK2R b KQ	İtalyan Açılışı	İtalyan Açılışı, Reddedilen Evans Gambiti, Pavlov Varyantı
r1bk1b1r/ppp2ppp/2p5/4Pn2/8/5N2/PPP2PPP/RNB2RK1 w -	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, l'Hermet Varyantı, Berlin Wall Savunması
r1bk2nr/pppp1Qpp/1b6/nP2q3/2B1P3/8/PBPP1PPP/RN2K2R b KQ	İtalyan Açılışı	İtalyan Açılışı, Reddedilen Evans Gambiti, Hicken Varyantı
r1bk2nr/pppp1ppp/2n3q1/1N6/8/8/PPPNBPPP/R2Q1RK1 w -	İskoç Açılışı	İskoç Açılışı, Rosenthal Varyantı
r1bk2nr/pppp1ppp/2n5/1N6/4q3/8/PPPQBPPP/RN3RK1 b -	İskoç Açılışı	İskoç Açılışı, Horwitz Atağı, Blackburne Varyantı
r1bnk2r/ppppnppp/5q2/1Bb5/3NP3/2P1B3/PP3PPP/RN1QK2R w KQkq	İskoç Açılışı	İskoç Açılışı, Paulsen, Gunsberg Savunması
r1bq1b1r/ppn3pp/2p1k3/3np3/2BPQ3/P1N5/1PP2PPP/R1B1K2R w KQ	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Fegatello Atağı, Leonhardt Varyantı
r1bq1bnr/pppp1k2/2n4p/8/3PPppP/2N5/PPP3P1/R1BQKB1R b KQ	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Hamppe-Allgaier Gambiti, Thorold Varyantı
r1bq1k1r/2p2ppp/p4n2/1pbPR1N1/3n4/1B6/PPPP1PPP/RNBQ2K1 w -	İspanyol Açılışı	İspanyol Açılışı, Rabinovich Varyantı
r1bq1rk1/1p1n1pbp/2pp1np1/p3p3/2PPP3/2N2N2/PP3PPP/R1BQRBK1 w -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Positional Savunması, Ana Devam Yolu
r1bq1rk1/1p1nbppp/p1p1pn2/2Pp2B1/3P4/2N1PN2/PP3PPP/2RQKB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Henneberger Varyantı
r1bq1rk1/1p1nbppp/p1p1pn2/2Pp2B1/3P4/2NBPN2/PP3PPP/2RQK2R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Henneberger Varyantı
r1bq1rk1/1p1nbppp/p1p1pn2/3P2B1/3P4/2N1PN2/PPQ2PPP/2R1KB1R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Atağı
r1bq1rk1/1p1nbppp/p1p1pn2/3p2B1/2PP4/2N1PN2/PPQ2PPP/2R1KB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Atağı
r1bq1rk1/1p1nbppp/p1p1pn2/3p2B1/2PP4/2N1PN2/PPQ2PPP/3RKB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Varyantı
r1bq1rk1/1p1nbppp/p1p1pn2/3p2B1/2PP4/P1N1PN2/1PQ2PPP/2R1KB1R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Atağı
r1bq1rk1/1p1nbppp/p1p2n2/3p2B1/3P4/2NBPN2/PPQ2PPP/2R1K2R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Atağı
r1bq1rk1/1p2ppbp/2np1np1/p7/2BNP3/2N1BP2/PPPQ2PP/R3K2R w KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Byrne Varyantı
r1bq1rk1/1p2ppbp/2np1np1/p7/4P3/1NN1B3/PPP1BPPP/R2Q1RK1 w -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Alekhine Devam Yolu
r1bq1rk1/1p3pbp/p2p1np1/n1pPp3/2P5/2N3P1/PPQNPPBP/R1B2RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Panno Varyantı, Blockade Devam Yolu
r1bq1rk1/1pp1ppbp/p1np1np1/8/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Panno Varyantı
r1bq1rk1/1pp1ppbp/p1np1np1/8/2PPP3/2N1BP2/PP2N1PP/R2QKB1R w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Panno Dizilişi
r1bq1rk1/1pp2ppp/2np1n2/p1b1p3/P1B1P3/2PP1N2/1P3PPP/RNBQ1RK1 w -	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo, a4 a5 ile
r1bq1rk1/1pp2ppp/p1np1n2/2b1p3/P1B1P3/2PP1N2/1P3PPP/RNBQ1RK1 w -	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bq1rk1/1ppnbppp/p3pn2/2Pp2B1/3P4/2N1PN2/PP3PPP/2RQKB1R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Henneberger Varyantı
r1bq1rk1/1ppnbppp/p3pn2/3P2B1/3P4/2N1PN2/PP3PPP/2RQKB1R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Swiss, Carlsbad Varyantı
r1bq1rk1/1ppnbppp/p3pn2/3p2B1/2PP4/2N1PN2/PP3PPP/2RQKB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Henneberger Varyantı
r1bq1rk1/1ppnppbp/p2p1np1/8/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Macar Varyantı
r1bq1rk1/2p1bpp1/p1np1n1p/1p2p3/4P3/1BP2N1P/PP1P1PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Smyslov Savunması
r1bq1rk1/2p1bppp/p1n2n2/1p1P4/4p3/1BP2N2/PP1P1PPP/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Marshall Atağı, Steiner Varyantı
r1bq1rk1/2p1bppp/p1n2n2/1p1pp3/4P3/1BP2N2/PP1P1PPP/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Marshall Atağı
r1bq1rk1/2p1bppp/p1n2n2/1p1pp3/4P3/1BPP1N2/PP2QPPP/RNB2RK1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Worrall Atağı, Castling Devam Yolu
r1bq1rk1/2p1bppp/p1np1n2/1p2p3/3PP3/1BP2N2/PP3PPP/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Yates Varyantı
r1bq1rk1/2p1bppp/p1np1n2/1p2p3/4P3/1BP2N1P/PP1P1PP1/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı
r1bq1rk1/2p1bppp/p1np1n2/1p2p3/4P3/1BP2N2/PP1P1PPP/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı
r1bq1rk1/2p1bppp/p1np1n2/1p2p3/4P3/1BPP1N2/PP3PPP/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Pilnik Varyantı
r1bq1rk1/2p1bppp/p1np1n2/1p2p3/4P3/2P2N2/PPBP1PPP/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Lutikov Varyantı
r1bq1rk1/2p1bppp/p1np1n2/1p2p3/4P3/PBP2N2/1P1P1PPP/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Suetin Varyantı
r1bq1rk1/2p1bppp/p2p1n2/np2p3/4P3/1BP2N1P/PP1P1PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Chigorin Savunması
r1bq1rk1/2p1bppp/p2p1n2/np2p3/4P3/2P2N1P/PPBP1PP1/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Chigorin Savunması
r1bq1rk1/2p1bppp/p4n2/1p2R3/8/1BP5/PP1P1PPP/RNBQ2K1 w -	İspanyol Açılışı	İspanyol Açılışı, Marshall Atağı, Original Marshall Atağı
r1bq1rk1/2p1bppp/p4n2/np1pp3/4P3/2P2N1P/PPBP1PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Chigorin Savunması, Gajewski Gambiti
r1bq1rk1/2pnbppp/p1np4/1p2p3/4P3/1BP2N1P/PP1P1PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Karpov Varyantı
r1bq1rk1/2pnbppp/p2p1n2/1p2p3/3PP2N/1BP4P/PP3PP1/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Breyer Savunması
r1bq1rk1/2pnbppp/p2p1n2/1p2p3/3PP3/1BP2N1P/PP3PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Breyer Savunması, Zaitsev Hybrid
r1bq1rk1/2ppbppp/p1n2n2/1p2p3/4P3/1B3N2/PPPP1PPP/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı
r1bq1rk1/2ppbppp/p1n2n2/1p2p3/4P3/1B3N2/PPPPQPPP/RNB2RK1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Worrall Atağı, Castling Devam Yolu
r1bq1rk1/2ppbppp/p1n2n2/1p2p3/P3P3/1B3N2/1PPP1PPP/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Anti-Marshall
r1bq1rk1/3nbppp/p2p4/npp1p3/3PP3/2P2N1P/PPB2PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Keres Savunması
r1bq1rk1/4bppp/p1np1n2/1pp1p3/3PP3/2P2N1P/PPB2PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Borisenko Varyantı
r1bq1rk1/4bppp/p1p5/1p1nR3/3P4/1BP5/PP3PPP/RNBQ2K1 b -	İspanyol Açılışı	İspanyol Açılışı, Marshall Atağı, Ana Devam Yolu
r1bq1rk1/4bppp/p1p5/1p1nR3/8/1BP5/PP1P1PPP/RNBQ2K1 w -	İspanyol Açılışı	İspanyol Açılışı, Marshall Atağı, Modern Varyant
r1bq1rk1/4bppp/p2p1n2/npp1p3/4P3/2P2N1P/PPBP1PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Chigorin Savunması
r1bq1rk1/4bppp/ppnppn2/8/2P1P3/N1N5/PP2BPPP/R1BQ1RK1 w -	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı, Modern Devam Yolu
r1bq1rk1/5ppp/p2b4/1p1p4/3P4/2P1R3/PP3PPP/RNBQ2K1 b -	İspanyol Açılışı	İspanyol Açılışı, Marshall Atağı, Re3 Varyantı
r1bq1rk1/bpp2ppp/p1np1n2/4p3/4P3/1BPP1N1P/PP3PP1/RNBQR1K1 b -	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo, Ana Devam Yolu
r1bq1rk1/p1p2ppp/2p2n2/3P4/1b6/2NB4/PPP2PPP/R1BQ1RK1 b -	Dört At Açılışı	Dört At Açılışı, İskoç Varyantı (kabul), Ana Devam Yolu
r1bq1rk1/p1pnbppp/1p3n2/1B1p2B1/3P4/2N1PN2/PP3PPP/2RQK2R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Capablanca Varyantı
r1bq1rk1/p1pnbppp/1p3n2/3p2B1/3P4/2NBPN2/PP3PPP/2RQK2R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Pillsbury Varyantı
r1bq1rk1/p1ppbppp/8/2p1P3/3B4/2N5/PPP1QPPP/R3R1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Rio de Janeiro Varyantı
r1bq1rk1/p2n1ppp/2pbpn2/1p6/3P4/2NBPN2/PPQ2PPP/R1B2RK1 b -	Semi-Slav Savunması	Semi-Slav Savunması, Chigorin Savunması
r1bq1rk1/p2nbppp/1pp1pn2/3p4/2PP1B2/5NP1/PPQ1PPBP/RN1R2K1 b -	Catalan Açılışı	Catalan Açılışı, Kapalı
r1bq1rk1/p2nbppp/1pp1pn2/3p4/2PP1B2/5NP1/PPQNPPBP/R4RK1 b -	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
r1bq1rk1/p2nbppp/1pp1pn2/3p4/2PP4/1P3NP1/P1Q1PPBP/RNB2RK1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı
r1bq1rk1/p2nbppp/1pp1pn2/3p4/2PP4/5NP1/PPQNPPBP/R1B2RK1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı Varyantı, Traditional Varyantı
r1bq1rk1/p2nbppp/1pp1pn2/3p4/P1PP4/5NP1/1PQ1PPBP/RNBR2K1 b -	Catalan Açılışı	Catalan Açılışı, Kapalı, Zagoryansky Varyantı
r1bq1rk1/p2nbppp/2p1pn2/1p1p4/2PP4/5NP1/PPQNPPBP/R1B2RK1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı Varyantı, Rabinovich Varyantı
r1bq1rk1/p2nbppp/2p1pn2/1p4B1/2BP4/2N1PN2/PP3PPP/2RQK2R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Fianchetto Varyantı
r1bq1rk1/p3bppp/1p1ppn2/n7/3NPP2/1BN1B3/PPP3PP/R2Q1RK1 w -	Sicilya Savunması	Sicilya Savunması, Sozin Atağı, Ana Devam Yolu, Sherbakov Varyantı
r1bq1rk1/pp1n1pbp/2pp1np1/4p3/2PPP3/2N2NPP/PP3PB1/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Klasik Ana Devam Yolu
r1bq1rk1/pp1n1pbp/3p1np1/2pP4/8/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Benoni Savunması	Benoni Savunması, Fianchetto Varyantı, Hastings Savunması
r1bq1rk1/pp1n1pp1/2p1pb1p/8/2BP4/2N1PN2/PP3PPP/2RQ1RK1 b -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Anti-Tartakower Varyantı, Petrosian Varyantı
r1bq1rk1/pp1n1ppp/2pbpn2/3p4/2PP4/1PN1PN2/PB2BPPP/R2QK2R b KQ	Semi-Slav Savunması	Semi-Slav Savunması, Normal Varyant
r1bq1rk1/pp1n1ppp/2pbpn2/3p4/2PP4/1PN1PN2/PB3PPP/R2QKB1R w KQ	Semi-Slav Savunması	Semi-Slav Savunması, Normal Varyant
r1bq1rk1/pp1n1ppp/2pbpn2/3p4/2PP4/1PN1PN2/PBQ2PPP/R3KB1R b KQ	Semi-Slav Savunması	Semi-Slav Savunması, Stoltz Varyantı
r1bq1rk1/pp1n1ppp/2pbpn2/3p4/2PP4/1PNBPN2/PB3PPP/R2QK2R b KQ	Semi-Slav Savunması	Semi-Slav Savunması, Chigorin Savunması
r1bq1rk1/pp1n1ppp/2pbpn2/3p4/3P4/1P1BPN2/PBP2PPP/RN1Q1RK1 w -	Rubinstein Açılışı	Rubinstein Açılışı, Semi-Slav Savunması
r1bq1rk1/pp1n1ppp/2pbpn2/3p4/3P4/1P1BPN2/PBPN1PPP/R2Q1RK1 b -	Rubinstein Açılışı	Rubinstein Açılışı, Semi-Slav Savunması
r1bq1rk1/pp1n1ppp/4pn2/2p5/1bBP4/2N1PN2/PP3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Gligoric Sistemi, Bronstein Varyantı
r1bq1rk1/pp1n1ppp/4pn2/2pp4/1bPP4/2NBPN2/PP3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Gligoric Sistemi
r1bq1rk1/pp1n2pp/2n1pp2/2bpP3/5PQ1/P1N2N2/1PP3PP/R1B1KB1R w KQ	Fransız Savunması	Fransız Savunması, Steinitz Varyantı, Brodsky-Jones Varyantı
r1bq1rk1/pp1nbpp1/2p1pn1p/3p4/2PP3B/2NBPN2/PP3PPP/2RQK2R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Bd3 Devam Yolu
r1bq1rk1/pp1nbpp1/2p1pn1p/3p4/2PP4/5NP1/PPQBPPBP/RN1R2K1 w -	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
r1bq1rk1/pp1nbpp1/4pn1p/2pp4/2PP3B/2N1PN2/PP3PPP/2RQKB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Ana Devam Yolu
r1bq1rk1/pp1nbppp/2p1p3/3n2B1/2BP3P/2N1PN2/PP3PP1/2RQK2R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Janowski Varyantı
r1bq1rk1/pp1nbppp/2p1p3/3n2B1/2BP4/2N1PN2/PP3PPP/2RQK2R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Capablanca Sistemi
r1bq1rk1/pp1nbppp/2p1p3/3p2B1/2PPn3/2N1PN2/PPQ2PPP/2R1KB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Atağı
r1bq1rk1/pp1nbppp/2p1pn2/3p2B1/2PP4/2N1PN2/PP3PPP/2RQKB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Ana Devam Yolu
r1bq1rk1/pp1nbppp/2p1pn2/3p2B1/2PP4/2N1PN2/PPQ2PPP/2R1KB1R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Atağı
r1bq1rk1/pp1nbppp/2p1pn2/3p2B1/2PP4/2N1PN2/PPQ2PPP/R3KB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Varyantı
r1bq1rk1/pp1nbppp/2p1pn2/3p2B1/2PP4/2NBPN2/PP3PPP/2RQK2R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Bd3 Devam Yolu
r1bq1rk1/pp1nbppp/2p1pn2/3p2B1/2PP4/2NBPN2/PP3PPP/R2QK2R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Botvinnik Varyantı
r1bq1rk1/pp1nbppp/2p1pn2/3p2B1/2PP4/P1N1PN2/1PQ2PPP/R3KB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Varyantı
r1bq1rk1/pp1nbppp/2p1pn2/3p4/2PP4/1P3NP1/P1Q1PPBP/RNB2RK1 b -	Catalan Açılışı	Catalan Açılışı, Kapalı
r1bq1rk1/pp1nbppp/2p1pn2/3p4/2PP4/1P3NP1/P1QBPPBP/RN3RK1 b -	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
r1bq1rk1/pp1nbppp/2p1pn2/3p4/2PP4/2NQ1NP1/PP2PPBP/R1B2RK1 b -	Catalan Açılışı	Catalan Açılışı, Kapalı, Botvinnik Varyantı
r1bq1rk1/pp1nbppp/2p1pn2/3p4/2PP4/5NP1/PPQBPPBP/RN1R2K1 b -	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
r1bq1rk1/pp1nbppp/2p1pn2/3p4/2PP4/5NP1/PPQBPPBP/RN3RK1 w -	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
r1bq1rk1/pp1nbppp/2p1pn2/3p4/2PP4/5NP1/PPQBPPBP/RNR3K1 b -	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
r1bq1rk1/pp1nbppp/2p1pn2/3p4/2PP4/5NP1/PPQNPPBP/R1B2RK1 b -	Catalan Açılışı	Catalan Açılışı, Kapalı, Ana Devam Yolu
r1bq1rk1/pp1nbppp/2p2n2/3p2B1/3P4/2NBPN2/PPQ2PPP/R3K2R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
r1bq1rk1/pp1nbppp/2pp1n2/8/P1BpP3/2N2N2/1PP1QPPP/R1B2RK1 w -	Philidor Savunması	Philidor Savunması, Lion Varyantı, Sozin Varyantı
r1bq1rk1/pp1nbppp/4pn2/2pP2B1/3P4/2N1PN2/PPQ2PPP/R3KB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Varyantı, Flohr Devam Yolu
r1bq1rk1/pp1nbppp/4pn2/2pp2B1/2PP4/2N1PN2/PPQ2PPP/R3KB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Varyantı
r1bq1rk1/pp1nppbp/2np2p1/8/2BNP3/2N1BP2/PPPQ2PP/R3K2R w KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Sosonko Varyantı
r1bq1rk1/pp1p1ppp/2n1pn2/2p5/2PP4/P1PBP3/5PPP/R1BQK1NR w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı
r1bq1rk1/pp1pppbp/2n2np1/2p5/2P5/1PN2NP1/P2PPPBP/R1BQ1RK1 b -	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Double Fianchetto
r1bq1rk1/pp1pppbp/2n2np1/2p5/2P5/2NP1NP1/PP2PPBP/R1BQ1RK1 b -	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Duchamp Varyantı
r1bq1rk1/pp1pppbp/2n2np1/2p5/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 b -	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Mecking Varyantı
r1bq1rk1/pp2bppp/2n1pn2/2pp4/2P5/1P2PNP1/P2P1PBP/RNBQ1RK1 w -	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Neo-Catalan (ret)
r1bq1rk1/pp2bppp/2n1pn2/2pp4/3P4/1P1BPN2/PBP2PPP/RN1Q1RK1 w -	Rubinstein Açılışı	Rubinstein Açılışı, Klasik Savunma
r1bq1rk1/pp2bppp/2n1pn2/2pp4/4P3/3P1NP1/PPPN1PBP/R1BQR1K1 b -	Şah Hint Atağı	Şah Hint Atağı, Sicilian Varyantı
r1bq1rk1/pp2bppp/2n2n2/2P5/3p4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, Klasik Tarrasch Gambiti
r1bq1rk1/pp2bppp/2n2n2/2pp2B1/3P4/2N2NP1/PP2PPBP/R2Q1RK1 b -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, Carlsbad Varyantı
r1bq1rk1/pp2bppp/2n2n2/2pp4/3P4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant
r1bq1rk1/pp2bppp/2n2n2/3p2B1/2pP4/2N2NP1/PP2PPBP/R2Q1RK1 w -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, İlerleme Varyantı
r1bq1rk1/pp2bppp/2np1n2/4p1B1/3NPP2/2N5/PPPQ2PP/2KR1B1R w -	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Klasik Varyant
r1bq1rk1/pp2bppp/2nppn2/6B1/3NPP2/2N5/PPPQ2PP/2KR1B1R b -	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Klasik Varyant
r1bq1rk1/pp2bppp/2nppn2/8/3NPP2/1BN1B3/PPP3PP/R2QK2R b KQ	Sicilya Savunması	Sicilya Savunması, Sozin Atağı, Fischer Varyantı
r1bq1rk1/pp2bppp/2nppn2/8/3NPP2/2N1B3/PPP1B1PP/R2Q1RK1 b -	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Modern Varyant
r1bq1rk1/pp2bppp/3ppn2/6B1/3QPP2/2N5/PPP3PP/2KR1B1R b -	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Klasik Varyant
r1bq1rk1/pp2bppp/3ppn2/6B1/3nPP2/2N5/PPPQ2PP/2KR1B1R w -	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Rauzer Atağı
r1bq1rk1/pp2pp1p/2n3p1/2pP4/4P3/2b2N2/P3BPPP/1RBQK2R w K	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Modern Değişim Varyantı, Pawn Grab Devam Yolu
r1bq1rk1/pp2ppbp/2n2np1/2p5/2P5/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Yugoslav Varyantı, Exchange Devam Yolu
r1bq1rk1/pp2ppbp/2n2np1/3p4/2PP4/2N2N2/PP2BPPP/R1BQ1RK1 w -	Grünfeld Savunması	Grünfeld Savunması, Üç At Varyantı, Burille Varyantı, Ters Tarrasch
r1bq1rk1/pp2ppbp/2n2np1/3p4/3P1B2/2N2NP1/PP2PPBP/R2Q1RK1 b -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
r1bq1rk1/pp2ppbp/2n2np1/3p4/3P4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
r1bq1rk1/pp2ppbp/2n2np1/3pN3/3P4/2N3P1/PP2PPBP/R1BQ1RK1 b -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
r1bq1rk1/pp2ppbp/2n3p1/8/2BPP3/4B3/P3NPPP/R2Q1RK1 b -	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Spassky Varyantı
r1bq1rk1/pp2ppbp/2np1np1/2pP4/2P5/2N2NP1/PP2PPBP/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Yugoslav Varyantı, Advance Devam Yolu
r1bq1rk1/pp2ppbp/2np1np1/8/2BNP3/2N1BP2/PPPQ2PP/R3K2R b KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Ana Devam Yolu
r1bq1rk1/pp2ppbp/2np1np1/8/2PNPP2/2N1B3/PP2B1PP/R2QK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Dört Piyon Atağı, Değişim Varyantı
r1bq1rk1/pp2ppbp/2np1np1/8/3NP1P1/2N1BP2/PPPQ3P/R3KB1R b KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Panov Varyantı
r1bq1rk1/pp2ppbp/2np1np1/8/3NP3/2N1B3/PPPQBPPP/2KR3R b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Grigoriev Varyantı
r1bq1rk1/pp2ppbp/2np1np1/8/3NP3/2N1B3/PPPQBPPP/R4RK1 b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Battery Varyantı
r1bq1rk1/pp2ppbp/2np1np1/8/3NP3/2N1BP2/PPPQ2PP/2KR1B1R b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Modern Devam Yolu
r1bq1rk1/pp2ppbp/2np1np1/8/3NP3/2N1BP2/PPPQ2PP/R3KB1R w KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı
r1bq1rk1/pp2ppbp/2np1np1/8/4P3/1NN1B3/PPP1BPPP/R2Q1RK1 b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Normal Devam Yolu
r1bq1rk1/pp2ppbp/n1pp1np1/6B1/2PPP3/2N5/PP1QBPPP/R3K1NR w KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Modern Savunma, Burgess Devam Yolu
r1bq1rk1/pp3ppp/2n1pn2/2p5/2BP4/P1P1PN2/5PPP/R1BQ1RK1 b -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Bernstein Savunması
r1bq1rk1/pp3ppp/2n1pn2/2pp4/1bPP4/2NBPN2/PP3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Gligoric Sistemi, Bernstein Savunması
r1bq1rk1/pp3ppp/2n1pn2/2pp4/2PP4/P1PBPN2/5PPP/R1BQ1RK1 b -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Bernstein Savunması, Exchange Devam Yolu
r1bq1rk1/pp3ppp/2n1pn2/8/1bBp4/P1N1PN2/1P3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Gligoric Sistemi, Bernstein Savunması
r1bq1rk1/pp3ppp/2n2n2/2bp4/N7/5NP1/PP2PPBP/R1BQ1RK1 b -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, Réti Varyantı
r1bq1rk1/pp3ppp/2nb1n2/1B1p2B1/3P4/2N2N2/PP3PPP/R2Q1RK1 b -	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı
r1bq1rk1/pp3ppp/2nbpn2/2pp4/2PP4/2NBPN2/PP3PPP/R1BQ1RK1 w -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Simetrik Varyant
r1bq1rk1/pp3ppp/2nbpn2/2pp4/3P4/1P1BPN2/PBP2PPP/RN1Q1RK1 w -	Rubinstein Açılışı	Rubinstein Açılışı, Bogoljubow Savunması
r1bq1rk1/pp3ppp/2nppn2/2p5/2PP4/2PBPN2/P4PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Rubinstein Sistemi, Hübner Varyantı
r1bq1rk1/pp4bp/2nppnp1/2p5/2P1PPPP/2N5/PP2B3/R1BQK1NR b KQ	Şah Hint Savunması	Şah Hint Savunması, Six Pawns Atağı
r1bq1rk1/ppp1bpp1/2n1p2p/3p4/2PPn2B/2N1PN2/PP3PPP/2RQKB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Lasker Savunması
r1bq1rk1/ppp1bpp1/2n1pn1p/3p4/2PP3B/2N1PN2/PP3PPP/2RQKB1R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
r1bq1rk1/ppp1bppp/2n1pn2/3p2B1/2PP4/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
r1bq1rk1/ppp1bppp/2n1pn2/8/3PN3/P5N1/1PP1BPPP/R1BQK2R w KQ	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Alekhine Gambiti, Alatortsev Varyantı
r1bq1rk1/ppp1bppp/2n5/3np3/8/3P1NP1/PP2PPBP/RNBQ1RK1 w -	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu
r1bq1rk1/ppp1bppp/2np1n2/4p3/2P5/2NP1NP1/PP2PPBP/R1BQK2R w KQ	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu, .. d6 ile, Be7
r1bq1rk1/ppp1npbp/2n3p1/1B1p4/3NP3/2N1B3/PPPQ1PPP/R3K2R w KQ	İspanyol Açılışı	İspanyol Açılışı, Cozio Savunması, Tartakower Gambiti
r1bq1rk1/ppp1npbp/3p1np1/3Pp3/1PP1P3/2N2N2/P3BPPP/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Bayonet Atağı
r1bq1rk1/ppp1npbp/3p1np1/3Pp3/2P1P3/2N2N2/PP1BBPPP/R2Q1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Korchnoi Atağı
r1bq1rk1/ppp1npbp/3p1np1/3Pp3/2P1P3/2N5/PP1NBPPP/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Modern Sistemi
r1bq1rk1/ppp1npbp/3p1np1/3Pp3/2P1P3/2N5/PP2BPPP/R1BQNRK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Klasik Sistemi
r1bq1rk1/ppp1npbp/3p2p1/3Pp2n/1PP1P3/2N2N2/P1Q1BPPP/R1B2RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Bayonet Atağı, Yepishin Devam Yolu
r1bq1rk1/ppp1npbp/3p2p1/3Pp2n/1PP1P3/2N2N2/P3BPPP/R1BQR1K1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Bayonet Atağı, Sokolov Devam Yolu
r1bq1rk1/ppp1nppN/3p4/3P4/2B1R3/8/PP3PPP/R2Q2K1 b -	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano, Therkatz-Herzog Varyantı
r1bq1rk1/ppp1nppp/3p1n2/1B2p1B1/1b2P3/2NP1N2/PPP2PPP/R2Q1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Simetrik Varyant
r1bq1rk1/ppp1p1bp/2np1np1/5p2/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Hollanda Savunması	Hollanda Savunması, Leningrad Varyantı, Matulovic Varyantı
r1bq1rk1/ppp1ppbp/2n2np1/3p4/2PP4/5NP1/PP2PPBP/RNBQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Klasik Varyant, Polgar Varyantı
r1bq1rk1/ppp1ppbp/2n2np1/8/2QPP3/2N2N2/PP3PPP/R1B1KB1R w KQ	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Byrne Varyantı
r1bq1rk1/ppp1ppbp/2n3p1/8/2BPP3/2P5/P3NPPP/R1BQK2R w KQ	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Simagin Improved Varyantı
r1bq1rk1/ppp1ppbp/2np1np1/6B1/2PPP3/2N5/PP2BPPP/R2QK1NR w KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Nc6 Savunması
r1bq1rk1/ppp1ppbp/2np1np1/8/2PP4/2N1PN2/PP2BPPP/R1BQK2R w KQ	Şah Hint Savunması	Şah Hint Savunması, Semi-Classical Varyantı, Hollywood Varyantı
r1bq1rk1/ppp1ppbp/2np1np1/8/2PP4/2N2NP1/PP2PPBP/R1BQK2R w KQ	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Carlsbad Varyantı
r1bq1rk1/ppp1ppbp/2np1np1/8/2PPP3/2N1BP2/PP4PP/R2QKBNR w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Yates Savunması
r1bq1rk1/ppp1ppbp/2np1np1/8/3PP3/2N2N2/PPP1BPPP/R1BQ1RK1 w -	Pirc Savunması	Pirc Savunması, Klasik Varyant, Quiet Sistemi, Chigorin Devam Yolu
r1bq1rk1/ppp1ppbp/n2p1np1/6B1/2PPP3/2N5/PP2BPPP/R2QK1NR w KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Modern Savunma
r1bq1rk1/ppp1ppbp/n2p1np1/8/2PPP3/2N2N2/PP2BPPP/R1BQK2R w KQ	Şah Hint Savunması	Şah Hint Savunması, Kazakh Varyantı
r1bq1rk1/ppp1ppbp/n4np1/8/2QPP3/2N2N2/PP3PPP/R1B1KB1R w KQ	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Prins Varyantı
r1bq1rk1/ppp2pbp/2np1np1/4p3/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Uhlmann-Szabo Sistemi
r1bq1rk1/ppp2pbp/2np1np1/4p3/2PPP3/2N2N2/PP2BPPP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Aronin-Taimanov Savunması
r1bq1rk1/ppp2pbp/n2p1np1/4p3/2PPP3/2N2N2/PP2BPPP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Glek Savunması
r1bq1rk1/ppp2ppp/1b1p1n2/4p3/N3P3/3P1B2/PPP2PPP/R1BQ1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Rubinstein Varyantı, Maróczy Varyantı
r1bq1rk1/ppp2ppp/2n1pn2/3p4/1bPP4/2N1PN2/PP1B1PPP/R2QKB1R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Ragozin Varyantı
r1bq1rk1/ppp2ppp/2n1pn2/3p4/1bPP4/2NBPN2/PP3PPP/R1BQ1RK1 b -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Ragozin Savunması
r1bq1rk1/ppp2ppp/2n1pn2/3p4/1bPP4/P1N1PN2/1P1B1PPP/R2QKB1R b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Ragozin Varyantı
r1bq1rk1/ppp2ppp/2n1pn2/8/1bpP4/2NBPN2/PP3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Ragozin Varyantı
r1bq1rk1/ppp2ppp/2n2n2/1B1pp3/4P3/2PP1N2/P1P2PPP/R1BQ1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Svenonius Varyantı
r1bq1rk1/ppp2ppp/2n2n2/2bpp3/2B1P3/2PP1N2/PP3PPP/RNBQ1RK1 w -	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bq1rk1/ppp2ppp/2nb1n2/3pp3/8/P2PP1PP/1PPN1PB1/R1BQK1NR b KQ	Dizilişi	Dizilişi, Shy Atağı
r1bq1rk1/ppp2ppp/2nb1n2/3pp3/8/PPPPPPP1/7P/RNBQKBNR b KQ	Dizilişi	Dizilişi, Su Aygırı Atağı
r1bq1rk1/ppp2ppp/2np1n2/1B2p3/1b2P3/2NP1N2/PPP2PPP/R1BQ1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Simetrik Varyant
r1bq1rk1/ppp2ppp/2np1n2/1B2p3/1b2P3/3P1N2/PPP1NPPP/R1BQ1RK1 b -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Simetrik Varyant
r1bq1rk1/ppp2ppp/2np1n2/1B2p3/4P3/2PP1N2/P1P2PPP/R1BQR1K1 b -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Janowski Varyantı
r1bq1rk1/ppp2ppp/2np1n2/2b1p3/2B1P3/2PP1N2/PP1N1PPP/R1BQ1RK1 b -	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bq1rk1/ppp2ppp/2np1n2/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQ1RK1 w -	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bq1rk1/ppp2ppp/2np1n2/2b1p3/2P5/2NP1NP1/PP2PPBP/R1BQ1RK1 b -	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu, .. d6 ile
r1bq1rk1/ppp2ppp/2np1n2/4p3/2P5/2P2NP1/PP2PPBP/R1BQ1RK1 w -	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu
r1bq1rk1/pppn1pb1/3p3p/3Pp1pn/2P1P2P/2N2NB1/PP2BPP1/R2QK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Petrosian Varyantı, Keres Savunması
r1bq1rk1/pppn1pbp/3p1np1/3Pp3/2P1P3/2N2N2/PP2BPPP/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Positional Savunması, Kapalı Devam Yolu
r1bq1rk1/pppn1pbp/3p1np1/3Pp3/2P1P3/2N2N2/PP2BPPP/R1BQK2R w KQ	Şah Hint Savunması	Şah Hint Savunması, Petrosian Varyantı, Normal Savunması
r1bq1rk1/pppn1pbp/3p1np1/4p3/1PPP4/2N1PN2/P3BPPP/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Semi-Classical Varyantı, Queenside Storm Devam Yolu
r1bq1rk1/pppn1pbp/3p1np1/4p3/2PP4/1PN2NP1/P3PPBP/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Double Fianchetto Atağı
r1bq1rk1/pppn1pbp/3p1np1/4p3/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Klasik Fianchetto
r1bq1rk1/pppn1pbp/3p1np1/4p3/2PPP3/2N2N2/PP2BPPP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Positional Savunması
r1bq1rk1/pppn1pbp/3p1np1/4p3/2PPP3/2N2N2/PP2BPPP/R1BQR1K1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı
r1bq1rk1/pppn1pbp/3p1np1/4p3/2PPP3/2N2NP1/PP3PBP/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Klasik Varyant
r1bq1rk1/pppn1pbp/5np1/4p3/2P5/2N1PN2/PP2BPPP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Semi-Classical Varyantı, Değişim Varyantı
r1bq1rk1/pppn1ppp/3bpn2/3p4/3P4/1P1BPN2/PBP2PPP/RN1Q1RK1 b -	Rubinstein Açılışı	Rubinstein Açılışı, Semi-Slav Savunması
r1bq1rk1/pppn2bp/3p2n1/2PPp1p1/4Pp2/2N2P2/PP2BBPP/2RQNRK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Klasik Sistemi, Kozul Gambiti
r1bq1rk1/pppnbBpp/3p1n2/4p1N1/3PP3/2N5/PPP2PPP/R1BQK2R b KQ	Philidor Savunması	Philidor Savunması, Nimzowitsch, Larobok Varyantı
r1bq1rk1/pppnbppp/4pn2/2Pp4/3P1B2/2N1PN2/PP3PPP/R2QKB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Harrwitz Atağı, İki At Savunması, Blockade Devam Yolu
r1bq1rk1/pppnbppp/4pn2/3p2B1/2PP4/1QN1PN2/PP3PPP/R3KB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rauzer Varyantı
r1bq1rk1/pppnbppp/4pn2/3p2B1/2PP4/2N1PN2/PP3PPP/2RQKB1R b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Ana Devam Yolu
r1bq1rk1/pppnbppp/4pn2/3p2B1/2PP4/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması
r1bq1rk1/pppnbppp/4pn2/3p2B1/2PP4/2N1PN2/PPQ2PPP/R3KB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Varyantı
r1bq1rk1/pppnbppp/4pn2/3p2B1/2PP4/2NBPN2/PP3PPP/R2QK2R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Botvinnik Varyantı
r1bq1rk1/pppnbppp/4pn2/3p4/2PP1B2/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Harrwitz Atağı, İki At Savunması
r1bq1rk1/pppnbppp/4pn2/3p4/2PP4/5NP1/PP2PPBP/RNBQ1RK1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı
r1bq1rk1/pppnbppp/4pn2/3p4/2PP4/5NP1/PPQ1PPBP/RNB2RK1 b -	Catalan Açılışı	Catalan Açılışı, Kapalı
r1bq1rk1/pppnn1bp/3p2p1/3Ppp2/2P1P1P1/2N2P2/PP2B2P/R1BQNRK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Klasik Sistemi, Benko Atağı
r1bq1rk1/pppnn1bp/3p2p1/3Ppp2/2P1P3/2N2P2/PP2B1PP/R1BQNRK1 w -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Klasik Sistemi, Traditional Devam Yolu
r1bq1rk1/pppnnpbp/3p2p1/3Pp3/2P1P3/2N1B3/PP2BPPP/R2QNRK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Klasik Sistemi, Neo-Classical Devam Yolu
r1bq1rk1/pppnppbp/3p1np1/6B1/2PPP3/2N5/PP2BPPP/R2QK1NR w KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Geller Savunması
r1bq1rk1/pppnppbp/3p1np1/8/2PP4/2N2NP1/PP2PPBP/R1BQK2R w KQ	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Debrecen Savunması
r1bq1rk1/pppnppbp/5np1/6N1/2BP4/1QN1P3/PP3PPP/R1B1K2R b KQ	Grünfeld Savunması	Grünfeld Savunması, Pachman Varyantı
r1bq1rk1/pppp1ppp/1bn2n2/1B2p1B1/3PP3/2P2N2/PP3PPP/RN1Q1RK1 b -	İspanyol Açılışı	İspanyol Açılışı, Klasik Varyant, Modern Ana Devam Yolu
r1bq1rk1/pppp1ppp/1bn2n2/1B2p3/3PP3/2P2N2/PP3PPP/RNBQ1RK1 w -	İspanyol Açılışı	İspanyol Açılışı, Klasik Savunma, Benelux Varyantı
r1bq1rk1/pppp1ppp/2B2n2/4p3/1b2P3/2N2N2/PPPP1PPP/R1BQ1RK1 b -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Nimzowitsch Varyantı
r1bq1rk1/pppp1ppp/2n1pn2/8/1bPP4/2N1PN2/PPQ2PPP/R1B1KB1R b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Zurich Varyantı
r1bq1rk1/pppp1ppp/2n2n2/1B2P3/1b1P1P2/2N5/PPP3PP/R1BQ1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Bardeleben Varyantı
r1bq1rk1/pppp1ppp/2n2n2/1B2p3/1b2P3/2NP1N2/PPP2PPP/R1BQ1RK1 b -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Double Spanish
r1bq1rk1/pppp1ppp/2n2n2/1B2p3/4P3/2bP1N2/PPP2PPP/R1BQ1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı
r1bq1rk1/pppp1ppp/2n2n2/2b1p3/2B1P3/2N2N2/PPPP1PPP/R1BQ1RK1 w -	İtalyan Açılışı	İtalyan Açılışı, Giuoco Pianissimo
r1bq1rk1/pppp1ppp/2n2n2/2b1p3/2B1P3/2NP1N2/PPP2PPP/R1BQ1RK1 b -	İtalyan Açılışı	İtalyan Açılışı, Giuoco Pianissimo
r1bq1rk1/pppp1ppp/2n2n2/4p3/1bP1P3/2N3P1/PP1PNPBP/R1BQK2R b KQ	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Ters Kapalı Sicilian
r1bq1rk1/pppp1ppp/2n2n2/b3N3/2BPP3/2P5/P4PPP/RNBQ1RK1 b -	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Richardson Atağı
r1bq1rk1/pppp1ppp/2n5/1B1P4/1b2p3/5N2/PPPP1PPP/R1BQ1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Gunsberg Counterattack
r1bq1rk1/pppp1ppp/5n2/1Bb1N3/3nP3/2N5/PPPP1PPP/R1BQ1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Rubinstein Varyantı, Marshall Varyantı
r1bq1rk1/pppp1ppp/5n2/2b1N3/B2nP3/2N5/PPPP1PPP/R1BQK2R w KQ	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Rubinstein Varyantı, Marshall Gambiti
r1bq1rk1/pppp1ppp/5n2/4n1N1/1bB5/8/PB3PPP/RN1Q1RK1 w -	İskoç Açılışı	İskoç Açılışı, Hanneken Varyantı
r1bq2k1/pppnbrpp/3pNn2/4p3/3PP3/2N5/PPP2PPP/R1BQK2R b KQ	Philidor Savunması	Philidor Savunması, Lion Varyantı, Forcing Devam Yolu
r1bq3r/ppp2k1p/2n3p1/2Qp4/3pP3/8/PPP2PPP/RNB1K2R w KQ	İskoç Açılışı	İskoç Açılışı, Cochrane-Shumov Savunması
r1bq3r/ppp3pp/5k2/3pN3/1n1Pn3/1Q3P2/PP4PP/RN2K2R b KQ	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano, Krause Varyantı
r1bq3r/ppppkBpp/2n2n2/2b1p1N1/3PP3/8/PPP2PPP/RNBQK2R b KQ	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Traxler Varyantı, Trencianske-Teplice Gambiti
r1bqk1nr/1pp2ppp/p1pb4/4p3/4P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı, King Bishop Varyantı
r1bqk1nr/1ppp1ppp/p1n5/2b1p3/B3P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Klasik Savunma Deferred
r1bqk1nr/1ppp1ppp/p1n5/4p3/Bb2P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Alapin Savunması Deferred
r1bqk1nr/1ppp1ppp/pbn5/4p3/PPB1P3/2N2N2/2PP1PPP/R1BQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Reddedilen Evans Gambiti, Showalter Varyantı
r1bqk1nr/2pp1ppp/p1n5/1pb1p3/4P3/1B3N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Graz Varyantı
r1bqk1nr/3p1ppp/p1n1p3/1pb5/4P3/1BN2N2/PP3PPP/R1BQ1RK1 w kq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Morphy Savunması Deferred
r1bqk1nr/p1pp1ppp/2n5/1pb1p3/1PB1P3/5N2/P1PP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Fontaine Karşı Gambiti
r1bqk1nr/p1pp1ppp/2n5/bp2p3/2BPP3/2P2N2/P4PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Leonhardt Karşı Gambiti
r1bqk1nr/p1pp1ppp/2n5/bp6/2BpP3/2P2N2/P4PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Johner Savunması
r1bqk1nr/pp1nbppp/2pp4/4P3/2B1P3/5N2/PPP2PPP/RNBQ1RK1 b kq	Philidor Savunması	Philidor Savunması, Hanham Varyantı, Steiner Varyantı
r1bqk1nr/pp1p1pbp/2n1p1p1/2p2P2/2B1P3/2N2N2/PPPP2PP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Grand Prix Atağı, Schofman Varyantı
r1bqk1nr/pp1p1pbp/2n1p1p1/2p5/2P5/2N2NP1/PP1PPPBP/R1BQ1RK1 b kq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Üç At, Fianchetto Varyantı
r1bqk1nr/pp1p1pbp/2n3p1/1Bp1p3/1P2P3/5N2/P1PP1PPP/RNBQR1K1 b kq	Sicilya Savunması	Sicilya Savunması, Nyezhmetdinov-Rossolimo Atağı, Gurgenidze Varyantı
r1bqk1nr/pp1p1pbp/2n3p1/1Bp1p3/3PP3/2P2N2/PP3PPP/RNBQ1RK1 b kq	Sicilya Savunması	Sicilya Savunması, Nyezhmetdinov-Rossolimo Atağı, Fianchetto Varyantı, Gufeld Gambiti
r1bqk1nr/pp1p1pbp/2n3p1/2p1p3/2P5/2N1P1P1/PP1P1PBP/R1BQK1NR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Botvinnik Sistemi Ters, e3 ile
r1bqk1nr/pp1p1pbp/2n3p1/2p1p3/2P5/2N2NP1/PP1PPPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Botvinnik Sistemi Ters, Nf3 ile
r1bqk1nr/pp1p1pbp/4p1p1/2p5/3nP3/3PB1P1/PPP1NPBP/R2QK1NR b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Smyslov Varyantı
r1bqk1nr/pp1p1ppp/2n1p3/2b5/2B1P3/2N2N2/PP3PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Morphy Savunması
r1bqk1nr/pp1p1ppp/2n1p3/8/1bB1P3/2N2N2/PP3PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Pin Savunması
r1bqk1nr/pp1pppbp/2n3p1/1Bp5/4PP2/5N2/PPPP2PP/RNBQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, McDonnell Atağı
r1bqk1nr/pp1pppbp/2n3p1/2p5/2P1P3/2N3P1/PP1P1PBP/R1BQK1NR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Botvinnik Sistemi
r1bqk1nr/pp1pppbp/2n3p1/2p5/2P5/2N2NP1/PP1PPPBP/R1BQK2R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Üç At, Fianchetto Varyantı
r1bqk1nr/pp1pppbp/2n3p1/2p5/2P5/2N3P1/PP1PPPBP/R1BQK1NR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Ultra-Symmetrical Varyantı
r1bqk1nr/pp1pppbp/2n3p1/2p5/4P3/2N3P1/PPPP1PBP/R1BQK1NR w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
r1bqk1nr/pp1pppbp/2n3p1/8/2PNP3/4B3/PP3PPP/RN1QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha, Maróczy Bind
r1bqk1nr/pp1pppbp/2n3p1/8/2PNP3/8/PP3PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha, Maróczy Bind
r1bqk1nr/pp2bppp/2n5/2pp2B1/3P4/2N2N2/PP2PPPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tarrasch Savunması
r1bqk1nr/pp2bppp/2np4/2p1p3/2B1P3/2NP1N2/PPP2PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Anti-Sveshnikov Varyantı, d6 ile
r1bqk1nr/pp2ppbp/2np2p1/2p5/2P5/2N2NP1/PP1PPPBP/R1BQ1RK1 b kq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Üç At, Fianchetto Varyantı
r1bqk1nr/pp2ppbp/2np2p1/2p5/4P3/2NP2P1/PPP2PBP/R1BQK1NR w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
r1bqk1nr/pp2ppbp/2np2p1/2p5/4P3/2NPB1P1/PPP2PBP/R2QK1NR b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
r1bqk1nr/pp2ppbp/2np2p1/2p5/4PP2/2NP2P1/PPP3BP/R1BQK1NR b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
r1bqk1nr/pp3pbp/2np2p1/2p1p3/2P5/2N2NP1/PP1PPPBP/R1BQ1RK1 w kq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Botvinnik Sistemi Ters, Nf3 ile
r1bqk1nr/pp3pbp/2np2p1/2p1p3/4P3/2NP2P1/PPP1NPBP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Botvinnik Savunması, Nge2 ile
r1bqk1nr/pp3pbp/2np2p1/2p1p3/4PP2/2NP2P1/PPP3BP/R1BQK1NR w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Botvinnik Savunması, f4 ile
r1bqk1nr/pp3ppp/2nb4/1Bpp4/3P4/2P2N2/PP3PPP/RNBQ1RK1 b kq	Sicilya Savunması	Sicilya Savunması, Gecikmiş Alapin Varyantı
r1bqk1nr/pp3ppp/2np4/2p1p1b1/2B1P3/2NP4/PPPN1PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Anti-Sveshnikov Varyantı, Kharlov-Kramnik Devam Yolu
r1bqk1nr/ppp1ppbp/2np2p1/8/2PPP3/2N5/PP3PPP/R1BQKBNR w KQkq	Modern Savunma	Modern Savunma, Kotov Varyantı
r1bqk1nr/ppp2pbp/2np2p1/4p3/2P1P3/2NP2P1/PP3PBP/R1BQK1NR b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Botvinnik Sistemi
r1bqk1nr/ppp2pbp/2np2p1/4p3/2P5/2NP2P1/PP2PPBP/R1BQK1NR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Kapalı Sistemi, Full Symmetry
r1bqk1nr/ppp2ppp/1b1p4/n2P4/2B1P3/5N2/PB3PPP/RN1Q1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Ulvestad Varyantı
r1bqk1nr/ppp2ppp/1b1p4/n5B1/2BPP3/2N2N2/P4PPP/R2Q1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Göring Atağı
r1bqk1nr/ppp2ppp/1bnp4/4p3/2BPP3/2P2N2/P4PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Lasker Savunması
r1bqk1nr/ppp2ppp/1bnp4/8/2BPP3/2N2N2/P4PPP/R1BQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Morphy Atağı
r1bqk1nr/ppp2ppp/1bnp4/8/2BPP3/5N2/P4PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, McDonnell Savunması, Ana Devam Yolu
r1bqk1nr/ppp2ppp/1bnp4/8/2BPP3/5N2/PP3PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, La Bourdonnais Varyantı
r1bqk1nr/ppp2ppp/2n1p3/8/3Pp3/P1N5/1PP2PPP/R1BQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Alekhine Gambiti, Kan Varyantı
r1bqk1nr/ppp2ppp/2n5/1Bbpp3/4P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Klasik Varyant, Konikowski Gambiti
r1bqk1nr/ppp2ppp/2n5/2bpp3/1PB1P3/5N2/P1PP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Hein Karşı Gambiti
r1bqk1nr/ppp2ppp/2np4/2b1P3/4P3/2N5/PPPP2PP/R1BQKBNR w KQkq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Quelle Gambiti
r1bqk1nr/ppp2ppp/2np4/b3p1B1/2BPP3/2P2N2/P4PPP/RN1QK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Sokolsky Varyantı
r1bqk1nr/ppp2ppp/2np4/b3p3/2B1P3/2P2N2/P2P1PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti
r1bqk1nr/ppp2ppp/2np4/b3p3/2BPP3/1QP2N2/P4PPP/RNB1K2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Tartakower Atağı
r1bqk1nr/ppp2ppp/2np4/b3p3/2BPP3/2P2N2/P4PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Bronstein Savunması
r1bqk1nr/ppp2ppp/2np4/b7/2BpP3/1QP2N2/P4PPP/RNB2RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Waller Atağı
r1bqk1nr/ppp2ppp/2p5/b3p3/4P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Alapin Savunması, Alapin Gambiti
r1bqk1nr/ppp3pp/1b1p1p2/n7/2BPP3/2N1BN2/P4PPP/R2Q1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Steinitz Varyantı
r1bqk1nr/pppn1ppp/3p4/2b1p3/4PP2/2N2N2/PPPP2PP/R1BQKB1R w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik, Hanham Varyantı
r1bqk1nr/pppp1Bpp/2n5/2b1p3/4P3/5N2/PPPP1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Jerome Gambiti
r1bqk1nr/pppp1pbp/2n3p1/4p3/2P5/2N3P1/PP1PPPBP/1RBQK1NR b Kkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Macar Atağı
r1bqk1nr/pppp1pbp/2n3p1/4p3/2P5/2N3P1/PP1PPPBP/R1BQK1NR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Taimanov Varyantı
r1bqk1nr/pppp1pbp/2n3p1/4p3/2P5/2NP2P1/PP2PPBP/R1BQK1NR b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Kapalı Sistemi
r1bqk1nr/pppp1pp1/2n5/2b1p3/4P2p/2N2NP1/PPPP1PBP/R1BQK2R w KQkq	Viyana Açılışı	Viyana Açılışı, Paulsen Varyantı, Mariotti Gambiti
r1bqk1nr/pppp1ppp/1bn5/1B2p3/4P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Klasik Varyant, Charousek Varyantı
r1bqk1nr/pppp1ppp/1bn5/4p3/1PB1P3/5N2/P1PP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Reddedilen Evans Gambiti
r1bqk1nr/pppp1ppp/1bn5/4p3/1PB1P3/5N2/PBPP1PPP/RN1QK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Reddedilen Evans Gambiti, Cordel Varyantı
r1bqk1nr/pppp1ppp/1bn5/4p3/PPB1P3/5N2/2PP1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Reddedilen Evans Gambiti
r1bqk1nr/pppp1ppp/2n5/1B2p3/1b2P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Alapin Savunması
r1bqk1nr/pppp1ppp/2n5/1Bb1p3/1P2P3/5N2/P1PP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Klasik Varyant, Spanish Wing Gambiti
r1bqk1nr/pppp1ppp/2n5/1Bb1p3/4P3/2P2N2/PP1P1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Klasik Varyant, Central Varyantı
r1bqk1nr/pppp1ppp/2n5/1Bb1p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Klasik Varyant
r1bqk1nr/pppp1ppp/2n5/2b1N3/4P3/8/PPPP1PPP/RNBQKB1R w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Busch-Gass Gambiti, Chiodini Gambiti
r1bqk1nr/pppp1ppp/2n5/2b1P3/4P3/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı, Bielefelder Gambiti
r1bqk1nr/pppp1ppp/2n5/2b1P3/8/5N2/PPP1PPPP/RNBQKB1R w KQkq	Englund Gambiti	Englund Gambiti, Felbecker Gambiti
r1bqk1nr/pppp1ppp/2n5/2b1p3/1PB1P3/5N2/P1PP1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti
r1bqk1nr/pppp1ppp/2n5/2b1p3/2B1P3/2P2N2/P2P1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, McDonnell Savunması
r1bqk1nr/pppp1ppp/2n5/2b1p3/2B1P3/2P2N2/PP1P1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant
r1bqk1nr/pppp1ppp/2n5/2b1p3/2B1P3/3P1N2/PPP2PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Pianissimo
r1bqk1nr/pppp1ppp/2n5/2b1p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano
r1bqk1nr/pppp1ppp/2n5/2b1p3/2BPP3/5N2/PPP2PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Rosentreter Gambiti
r1bqk1nr/pppp1ppp/2n5/2b3N1/2BpP3/8/PPP2PPP/RNBQK2R b KQkq	İskoç Açılışı	İskoç Açılışı, İskoç Gambiti, Sarratt Varyantı
r1bqk1nr/pppp1ppp/2n5/2b5/2BpP3/5N2/PPP2PPP/RNBQK2R w KQkq	İskoç Açılışı	İskoç Açılışı, Haxo Gambiti
r1bqk1nr/pppp1ppp/2n5/2b5/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Klasik Varyant
r1bqk1nr/pppp1ppp/2n5/2b5/3pPP2/2P2N2/PP4PP/RNBQKB1R b KQkq	Merkez Açılışı	Merkez Açılışı, Halasz-McDonnell Gambiti, Crocodile Varyantı
r1bqk1nr/pppp1ppp/2n5/2b5/4P3/1N6/PPP2PPP/RNBQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Potter Varyantı
r1bqk1nr/pppp1ppp/2n5/4p3/1b2P3/2N2N2/PPPP1PPP/R1BQKB1R w KQkq	Üç At Açılışı	Üç At Açılışı
r1bqk1nr/pppp1ppp/2n5/4p3/1bB1P3/5N2/P1PP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Kabul Edilen Evans Gambiti
r1bqk1nr/pppp1ppp/2n5/8/1b1NP3/8/PPP2PPP/RNBQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Malaniuk Varyantı
r1bqk1nr/pppp1ppp/2n5/8/1b2P3/1N6/PPP2PPP/RNBQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Romanishin Varyantı
r1bqk1nr/pppp1ppp/2n5/8/1b2P3/2N2N2/PP3PPP/R1BQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Göring Gambiti, Ana Devam Yolu
r1bqk1nr/pppp1ppp/2n5/8/1bBPP3/5N2/P2B1PPP/RN1QK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Harding Varyantı
r1bqk1nr/pppp1ppp/2n5/8/1bBpP3/5N2/PPP2PPP/RNBQK2R w KQkq	İskoç Açılışı	İskoç Açılışı, İskoç Gambiti, London Savunması
r1bqk1nr/pppp1ppp/2n5/b3P3/2B5/2P2N2/P4PPP/RNBQK2R b KQkq	İskoç Açılışı	İskoç Açılışı, Cochrane Varyantı
r1bqk1nr/pppp1ppp/2n5/b3p3/2B1P3/2P2N2/P2P1PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Slow Varyantı
r1bqk1nr/pppp1ppp/2n5/b3p3/2B1P3/2P2N2/P2P1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Ana Devam Yolu
r1bqk1nr/pppp1ppp/2n5/b7/2B1P3/2Pp1N2/P4PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Dufresne Savunması
r1bqk1nr/pppp1ppp/2n5/b7/2B1P3/2p2N2/P4PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Compromised Savunması
r1bqk1nr/pppp1ppp/2n5/b7/2BpP3/2P2N2/P4PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Pierce Savunması
r1bqk1nr/pppp1ppp/2nb4/4p3/2B1P3/2P2N2/P2P1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Stone-Ware Varyantı
r1bqk1nr/pppp1ppp/8/1Bb1p3/1P1nP3/5N2/P1PP1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Klasik Savunma, Zaitsev Varyantı
r1bqk1nr/pppp2pp/2n5/1Bb1pp2/4P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Klasik Varyant, Cordel Gambiti
r1bqk1nr/pppp2pp/2n5/2b1p1N1/2B1Pp2/3P4/PPP2PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Pianissimo, Dubois Varyantı
r1bqk1nr/pppp2pp/2n5/2b1pp2/2B1P3/3P1N2/PPP2PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Pianissimo, Lucchini Gambiti
r1bqk1nr/pppp2pp/6n1/4Pp2/1bBP4/2N2Q2/PPP2PPP/R1B1K2R w KQkq	Dört At Açılışı	Dört At Açılışı, Halloween Gambiti, Oldtimer Varyantı
r1bqk1nr/ppppb1pp/2n5/1B2p3/4N3/5N2/PPPP1PPP/R1BQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Schliemann Savunması, Kostić Savunması
r1bqk1nr/ppppbppp/2n5/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Lucena Varyantı
r1bqk1nr/ppppbppp/2n5/4p3/2B1P3/2P2N2/P2P1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Anderssen Varyantı
r1bqk1nr/ppppbppp/2n5/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Macar Savunması
r1bqk1nr/ppppbppp/2n5/4p3/4P3/2P2N2/PP1P1PPP/RNBQKB1R w KQkq	Ponziani Açılışı	Ponziani Açılışı, Romanishin Varyantı
r1bqk1nr/ppppbppp/2n5/8/2BpP3/5N2/PPP2PPP/RNBQK2R w KQkq	İskoç Açılışı	İskoç Açılışı, Benima Savunması
r1bqk1nr/ppppbppp/2n5/8/4P3/2P1Q3/PP3PPP/RNB1KBNR w KQkq	Merkez Açılışı	Merkez Açılışı, Charousek Varyantı
r1bqk1nr/ppppbppp/2n5/8/4Pp2/2N2N2/PPPP2PP/R1BQKB1R w KQkq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Cunningham Savunması
r1bqk1nr/ppppbppp/8/n3p3/2BPP3/2P2N2/P4PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Anderssen Varyantı, Cordel Devam Yolu
r1bqk1r1/pp2np1Q/2n1p3/3pP3/3p4/P1P5/2P2PPP/R1B1KBNR w KQq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Poisoned Pawn Varyantı
r1bqk2r/1p1p1ppp/p1n1pn2/8/1bPNP3/2N5/PPB2PPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Maróczy Bind, Bronstein Varyantı
r1bqk2r/1p1p1ppp/p1n1pn2/8/1bPNP3/2NB4/PP3PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Maróczy Bind, Bronstein Varyantı
r1bqk2r/1pp1bppp/p1np1n2/4p3/B3P3/5N2/PPPP1PPP/RNBQR1K1 w kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Averbakh Varyantı
r1bqk2r/1pp2ppp/2np1n2/p1b1p3/2B1P3/2PP1N2/PP3PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/1pp2ppp/p1np1n2/2b1p3/2B1P3/2PP1N2/PP1N1PPP/R1BQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo, a6 ile
r1bqk2r/1pp2ppp/p1np1n2/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/1pp2ppp/p1np1n2/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQR1K1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/1pp2ppp/p1np1n2/2b1p3/2P5/2NP1NP1/PP2PPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu, .. d6 ile, a6
r1bqk2r/1pp2ppp/p1np1n2/2b1p3/P1B1P3/2PP1N2/1P3PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/1ppp1ppp/2n2n2/p1b1p3/2B1P3/2PP1N2/PP3PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo, a5 ile
r1bqk2r/1ppp1ppp/p1n2n2/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo, a6 ile
r1bqk2r/1ppp1ppp/p1n2n2/2b1p3/B3P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Møller Varyantı
r1bqk2r/1pppbppp/p1B2n2/4p3/4P3/5N2/PPPP1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Gecikmiş Exchange
r1bqk2r/1pppbppp/p1n2n2/4p3/B2PP3/5N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Center Atağı
r1bqk2r/1pppbppp/p1n2n2/4p3/B3P3/2N2N2/PPPP1PPP/R1BQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Morphy Atağı
r1bqk2r/1pppbppp/p1n2n2/4p3/B3P3/3P1N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Martinez Varyantı
r1bqk2r/1pppbppp/p1n2n2/4p3/B3P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı
r1bqk2r/1pppbppp/p1n2n2/4p3/B3P3/5N2/PPPPQPPP/RNB2RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Worrall Atağı
r1bqk2r/1pppbppp/p1n5/4P3/B2pn3/2P2N2/PP3PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Basque Gambiti
r1bqk2r/1pppbppp/p1n5/4P3/B3n3/2p2N2/PP3PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Center Atağı, Basque Gambiti
r1bqk2r/2p1bppp/p1np1n2/1p2p3/3PP3/1B3N2/PPP2PPP/RNBQR1K1 b kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Rosen Atağı
r1bqk2r/2p1bppp/p1np1n2/1p2p3/4P3/1B3N2/PPPPQPPP/RNB2RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Worrall Atağı, Gecikmiş Castling Devam Yolu
r1bqk2r/2pp1ppp/p1n2n2/1pb1p3/4P3/1B3N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Neo-Arkhangelsk Varyantı
r1bqk2r/2ppbppp/p1n2n2/1p2p3/4P3/1B3N2/PPPP1PPP/RNBQR1K1 b kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı
r1bqk2r/2ppbppp/p1n2n2/1p2p3/P3P3/1B3N2/1PPP1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Wing Atağı
r1bqk2r/4bppp/p2p1n2/1pp5/3QP3/1B6/PPP2PPP/RNB1R1K1 w kq	İspanyol Açılışı	İspanyol Açılışı, Noah Ark Tuzağı
r1bqk2r/4bppp/p2ppn2/1p4B1/3QPP2/2N5/PPP3PP/2KR1B1R w kq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Klasik Varyant, Kantscher Devam Yolu
r1bqk2r/5pbp/p1np1p2/1p1Np3/4P3/N7/PPP2PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı, Sveshnikov Varyantı, Novosibirsk Varyantı
r1bqk2r/5ppp/p1n1pn2/1pb1P3/2B5/5N2/PP2QPPP/RNB2RK1 b kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik, Furman Varyantı
r1bqk2r/bpp2ppp/p1np1n2/4p3/2B1P3/2PP1N2/PP3PPP/RNBQR1K1 w kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/bpp2ppp/p1np1n2/4p3/P1B1P3/2PP1N2/1P3PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/p1ppbppp/2p5/4Pn2/8/5N2/PPP1QPPP/RNB2RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Cordel Varyantı
r1bqk2r/p3ppbp/2pp1np1/2p5/4PP2/3P1N2/PPP3PP/RNBQ1RK1 w kq	Sicilya Savunması	Sicilya Savunması, McDonnell Atağı
r1bqk2r/pnppbppp/2p5/4P3/2P5/5N2/PP2QPPP/RNB2RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Zukertort Varyantı
r1bqk2r/pnppbppp/2p5/4P3/3N4/8/PPP1QPPP/RNB2RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Winawer Atağı
r1bqk2r/pnppbppp/2p5/4P3/8/1P3N2/P1P1QPPP/RNB2RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Pillsbury Varyantı
r1bqk2r/pp1n1pp1/2pbp2p/8/3PQ3/3B1N2/PPP2PPP/R1B1K2R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Karpov Varyantı, Modern Ana Devam Yolu
r1bqk2r/pp1n1ppp/2p1pn2/3p4/1bPP4/2NBPN2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Romih Varyantı
r1bqk2r/pp1n1ppp/2pb4/4P3/2P1Q3/5N2/PP3PPP/R1B1KB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Stoltz Varyantı, Center Varyantı, Mikhalchishin Devam Yolu
r1bqk2r/pp1n1ppp/2pbpn2/3p4/2PP2P1/2N1PN2/PPQ2P1P/R1B1KB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Stoltz Varyantı, Shabalov Atağı
r1bqk2r/pp1n1ppp/2pbpn2/3p4/2PP4/1PN1PN2/P1Q2PPP/R1B1KB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Stoltz Varyantı
r1bqk2r/pp1n1ppp/2pbpn2/3p4/2PP4/2NBPN2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Chigorin Savunması
r1bqk2r/pp1n1ppp/2pbpn2/3p4/2PP4/2NBPN2/PPQ2PPP/R1B1K2R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Chigorin Savunması
r1bqk2r/pp1n1ppp/2pbpn2/3p4/2PPP3/2N2N2/PPQ2PPP/R1B1KB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Stoltz Varyantı, Center Varyantı
r1bqk2r/pp1n1ppp/3bpn2/2pp2B1/3P4/2P1PN2/PP1N1PPP/R2QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
r1bqk2r/pp1n1ppp/4pn2/2pp2B1/1bPP4/2N1PN2/PP3PPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Westphalian Varyantı
r1bqk2r/pp1nbppp/2p1pn2/3p4/2PP4/2NBPN2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Bogoljubow Varyantı
r1bqk2r/pp1nbppp/2p2n2/3p2B1/3P4/2N1PN2/PP3PPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Positional Varyantı
r1bqk2r/pp1nbppp/2p2n2/3p2B1/3P4/2N1PN2/PPQ2PPP/R3KB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
r1bqk2r/pp1nbppp/2p2n2/3p2B1/3P4/2NBP3/PPQ2PPP/R3K1NR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
r1bqk2r/pp1nbppp/2pp1n2/4p3/3PP3/2N2N2/PPP1BPPP/R1BQ1RK1 w kq	Philidor Savunması	Philidor Savunması, Lion Varyantı, Lion Claw, Be2 ve c6 ile
r1bqk2r/pp1nbppp/4pn2/2pp2B1/3P4/2P1PN2/PP1N1PPP/R2QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
r1bqk2r/pp1p1ppp/2n1p3/2P5/1bP5/1QN2N2/PP1nPPPP/R3KB1R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Spielmann Varyantı, Carlsbad Varyantı
r1bqk2r/pp1p1ppp/2n1p3/2n5/1bP5/1QN2N2/PP1BPPPP/R3KB1R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Spielmann Varyantı, Stahlberg Varyantı
r1bqk2r/pp1p1ppp/2n1pn2/1Nb5/4P3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Dört At Varyantı, Cobra Varyantı
r1bqk2r/pp1p1ppp/2n1pn2/2P5/1bP5/1QN5/PP2PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Spielmann Varyantı, Romanovsky Gambiti
r1bqk2r/pp1p1ppp/2nNpn2/8/1b2P3/2N5/PPP2PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Dört At Varyantı, American Atağı
r1bqk2r/pp1p2pp/2n1p3/2n2p2/1bP5/2N2NP1/PPQBPP1P/R3KB1R b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Spielmann Varyantı, Stahlberg Varyantı
r1bqk2r/pp1pbppp/2n2n2/2p1p3/2B1P3/2NP1N2/PPP2PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Anti-Sveshnikov Varyantı, Nf6 ile
r1bqk2r/pp1pnpbp/2n3p1/2p1p3/2P5/2N2NP1/PP1PPPBP/R1BQ1RK1 w kq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Botvinnik Sistemi Ters, Nf3 ile
r1bqk2r/pp1pnpbp/2n3p1/2p1p3/2P5/2NP1NP1/PP2PPBP/R1BQ1RK1 b kq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Botvinnik Sistemi Ters, Nf3 ile
r1bqk2r/pp1pnpbp/2n3p1/2p1p3/2P5/P1N2NP1/1P1PPPBP/R1BQ1RK1 b kq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Botvinnik Sistemi Ters, Nf3 ile
r1bqk2r/pp1pppbp/2n2np1/1Bp5/3PP3/2P2N2/PP3PPP/RNBQ1RK1 b kq	Sicilya Savunması	Sicilya Savunması, Nyezhmetdinov-Rossolimo Atağı, Fianchetto Varyantı, Lutikov Gambiti
r1bqk2r/pp1pppbp/2n2np1/1Bp5/4PP2/2P2N2/PP1P2PP/RNBQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, McDonnell Atağı
r1bqk2r/pp1pppbp/2n2np1/1Bp5/Q3P3/2P2N2/PP1P1PPP/RNB2RK1 b kq	Sicilya Savunması	Sicilya Savunması, Nyezhmetdinov-Rossolimo Atağı, Fianchetto Varyantı, Totsky Atağı
r1bqk2r/pp1pppbp/2n2np1/2p5/2P5/2N2NP1/PP1PPPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Full Symmetry Devam Yolu
r1bqk2r/pp1pppbp/2n2np1/8/2BNP3/2N1B3/PPP2PPP/R2QK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha, Modern Bc4 Varyantı
r1bqk2r/pp1pppbp/2n3p1/8/2PNP1n1/2N1B3/PP3PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha, Maróczy Bind, Breyer Varyantı
r1bqk2r/pp2bppp/2n1p3/2pn4/8/2N2NP1/PP1PPPBP/R1BQ1RK1 w kq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Keres Savunması
r1bqk2r/pp2bppp/2n1pn2/2pp4/2P5/1P3NP1/P2PPPBP/RNBQ1RK1 w kq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Tarrasch Savunması
r1bqk2r/pp2bppp/2n2n2/2pp4/3P4/2N2NP1/PP2PPBP/R1BQK2R w KQkq	Tarrasch Savunması	Tarrasch Savunması, Prague Varyantı, Ana Devam Yolu
r1bqk2r/pp2bppp/2nppn2/6B1/3NP3/2N5/PPPQ1PPP/R3KB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Klasik Varyant
r1bqk2r/pp2bppp/2nppn2/8/2BNP3/2N1B3/PPP1QPPP/R3K2R b KQkq	Sicilya Savunması	Sicilya Savunması, Velimirovic Atağı
r1bqk2r/pp2bppp/2nppn2/8/3NPP2/2N1BQ2/PPP3PP/R3KB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Tal Varyantı
r1bqk2r/pp2npbp/2np2p1/2p1p3/2P5/2NP1NP1/PP2PPBP/R1BQ1RK1 w kq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Botvinnik Sistemi Ters, Nf3 ile
r1bqk2r/pp2npbp/2np2p1/2p1p3/4PP2/2NP2PN/PPP3BP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Botvinnik Savunması, Edge Varyantı
r1bqk2r/pp2nppp/2n1p3/2ppP3/3P4/P1P2N2/2P2PPP/R1BQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
r1bqk2r/pp2nppp/2n1p3/2ppP3/3P4/P1PB1N2/2P2PPP/R1BQK2R b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
r1bqk2r/pp2nppp/2n1p3/2ppP3/P2P4/2P2N2/2P2PPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
r1bqk2r/pp2nppp/2n5/1Bbp4/8/2P2N2/PP1N1PPP/R1BQ1RK1 b kq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Açık Sistemi, Ana Devam Yolu
r1bqk2r/pp2nppp/2n5/2pp4/3P4/2N2N2/PP2PPPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tarrasch Savunması
r1bqk2r/pp2ppbp/2np1np1/8/2BNP3/2N1B3/PPP2PPP/R2QK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Modern Bc4 Varyantı
r1bqk2r/pp2ppbp/2np1np1/8/3NP3/2N1B3/PPP1BPPP/R2Q1RK1 b kq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant
r1bqk2r/pp2ppbp/2np1np1/8/3NP3/2N1B3/PPP1BPPP/R2QK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant
r1bqk2r/pp2ppbp/2np1np1/8/3NP3/2N1B3/PPPQBPPP/R3K2R b KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Amsterdam Varyantı
r1bqk2r/pp2ppbp/2np1np1/8/3NP3/2N1BP2/PPP3PP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Belezky Devam Yolu
r1bqk2r/pp2ppbp/2np1np1/8/4P3/1NN1B3/PPP1BPPP/R2QK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant
r1bqk2r/pp2ppbp/2np2pn/8/2P1P3/8/PPN1BPPP/RNBQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha, Simagin Varyantı
r1bqk2r/pp3ppp/2n2n2/2bp4/3N4/2N3P1/PP2PPBP/R1BQK2R w KQkq	Tarrasch Savunması	Tarrasch Savunması, Dubov Tarrasch
r1bqk2r/pp3ppp/2nbpn2/3p4/2PP4/P1N2N2/1P3PPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması
r1bqk2r/pp3ppp/2nppn2/2p5/2PP4/2PBPN2/P4PPP/R1BQK2R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Rubinstein Sistemi, Hübner Varyantı
r1bqk2r/ppp1bpp1/5n1p/3P4/2P1p3/5N2/PPP1QPPP/RNB1K2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Maróczy Varyantı
r1bqk2r/ppp1bppp/2n2n2/3p2B1/3P4/2N1PN2/PP3PPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı
r1bqk2r/ppp1bppp/2n5/1B1pp3/3Pn3/5N2/PPP1QPPP/RNB2RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Trifunovic Varyantı
r1bqk2r/ppp1bppp/2n5/3p4/2PPn3/3B1N2/PP3PPP/RNBQ1RK1 b kq	Petrov Savunması	Petrov Savunması, Klasik Atak, Jaenisch Varyantı
r1bqk2r/ppp1bppp/2n5/3p4/3Pn3/3B1N2/PPP2PPP/RNBQR1K1 b kq	Petrov Savunması	Petrov Savunması, Klasik Atak, Chigorin Varyantı
r1bqk2r/ppp1bppp/4pn2/6B1/3n4/2NB1N2/PPP3PP/R2Q1R1K b kq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Euwe Savunması, Zilbermints Gambiti
r1bqk2r/ppp1bppp/8/3P4/1n1Pn3/3B1N2/PP3PPP/RNBQ1RK1 b kq	Petrov Savunması	Petrov Savunması, Klasik Atak, Chigorin Varyantı, Browne Atağı
r1bqk2r/ppp1bppp/8/3p4/1nPPn3/5N2/PP2BPPP/RNBQ1RK1 b kq	Petrov Savunması	Petrov Savunması, Klasik Atak, Chigorin Varyantı, Ana Devam Yolu
r1bqk2r/ppp1nppp/1b1p4/n2P4/2B1P3/5N2/PB3PPP/RN1Q1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Paulsen Varyantı
r1bqk2r/ppp1nppp/3p1b2/3P4/2B1R1P1/5N2/PP3P1P/R1BQ2K1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Greco Gambiti, Moeller-Bayonet Atağı
r1bqk2r/ppp1ppbp/n2p1np1/8/2PPPP2/2N5/PP4PP/R1BQKBNR w KQkq	Şah Hint Savunması	Şah Hint Savunması, Dört Piyon Atağı, Modern Savunma
r1bqk2r/ppp2pbp/2np2pn/4p3/2P5/2N1P1P1/PP1PNPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Kapalı, Taimanov Varyantı
r1bqk2r/ppp2pp1/2np1n1p/2b1p3/2B1P3/2PP1N2/PP1N1PPP/R1BQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/ppp2pp1/2np1n1p/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo, h6 ile
r1bqk2r/ppp2pp1/2np1n1p/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQR1K1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/ppp2pp1/2np1n1p/2b1p3/2P5/2NP1NP1/PP2PPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu, .. d6 ile, h6
r1bqk2r/ppp2pp1/5n1p/2bP4/2P1p3/8/PPPNQPPP/RNB1K2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Polerio Savunması, Yankovich Varyantı
r1bqk2r/ppp2ppp/1bnp1n2/4p3/2B1P3/2PP1N2/PP3PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/ppp2ppp/2n1pn2/3p4/2PP4/P1Q5/1P2PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Noa Varyantı, Botvinnik Varyantı
r1bqk2r/ppp2ppp/2n1pn2/8/QbpP4/5NP1/PP2PPBP/RNB1K2R w KQkq	Catalan Açılışı	Catalan Açılışı, Açık Savunması, Modern Sharp Varyantı
r1bqk2r/ppp2ppp/2n2n2/2bPp3/8/2N3P1/PPPPNPBP/R1BQK2R b KQkq	Viyana Açılışı	Viyana Açılışı, Paulsen Varyantı, Pollock Gambiti
r1bqk2r/ppp2ppp/2n2n2/2bpP3/2Bp4/2P2N2/PP3PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Greco Gambiti, Modern Devam Yolu
r1bqk2r/ppp2ppp/2n2n2/2bpp3/2B1P3/2PP1N2/PP3PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, d5 ile
r1bqk2r/ppp2ppp/2n2n2/2bpp3/4P3/2N3P1/PPPPNPBP/R1BQK2R w KQkq	Viyana Açılışı	Viyana Açılışı, Paulsen Varyantı
r1bqk2r/ppp2ppp/2n5/1B1pP3/1b1Pn3/5N2/PP3PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Greco Gambiti, Anderssen Varyantı
r1bqk2r/ppp2ppp/2n5/2bnp3/8/2N2NP1/PP1PPPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu, Bc5 ile
r1bqk2r/ppp2ppp/2n5/3np1N1/1bBP4/8/PPP2PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Pincus Varyantı
r1bqk2r/ppp2ppp/2n5/3p4/2BP4/1Qb2N2/P4PPP/R1B2RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano, Bernstein Varyantı
r1bqk2r/ppp2ppp/2n5/3p4/2BPn3/B1P2N2/P4PPP/R2Q1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano, Steinitz Varyantı
r1bqk2r/ppp2ppp/2n5/3pp3/2PPn3/P3P3/1PQ2PPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Noa Varyantı, San Remo Varyantı
r1bqk2r/ppp2ppp/2np1n2/2b1p1B1/2B1P3/2NP1N2/PPP2PPP/R2QK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Pianissimo, Canal Varyantı
r1bqk2r/ppp2ppp/2np1n2/2b1p3/1PB1P3/2PP1N2/P4PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo, Albin Varyantı
r1bqk2r/ppp2ppp/2np1n2/2b1p3/2B1P3/2NP1N2/PPP2PPP/R1BQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Pianissimo
r1bqk2r/ppp2ppp/2np1n2/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/ppp2ppp/2np1n2/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/ppp2ppp/2np1n2/2b1p3/2P5/2NP1NP1/PP2PPBP/R1BQK2R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu, .. d6 ile
r1bqk2r/ppp2ppp/2np1n2/4p3/1bP1P3/2N3P1/PP1PNPBP/R1BQK2R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Ters Kapalı Sicilian
r1bqk2r/ppp2ppp/2nppn2/8/1bPP4/2N2N2/PPQ1PPPP/R1B1KB1R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Milner-Barry Varyantı
r1bqk2r/ppp2ppp/2nppn2/8/1bPP4/2N2N2/PPQBPPPP/R3KB1R b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Zurich Varyantı
r1bqk2r/ppp2ppp/2p2n2/2b5/4P3/2N5/PPPP1PPP/R1BQKB1R w KQkq	Petrov Savunması	Petrov Savunması, Kabul Edilen Stafford Gambiti
r1bqk2r/ppp2ppp/2p2n2/2b5/4P3/3P4/PPP2PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması, Kabul Edilen Stafford Gambiti
r1bqk2r/ppp2ppp/3p1n2/4p1B1/2BnP3/8/PPP2PPP/RN1Q1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması
r1bqk2r/pppn1ppp/4pn2/3p2B1/1bPP4/2N1P3/PP3PPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Manhattan Varyantı
r1bqk2r/pppnbBpp/3p1n2/4p3/3PP3/2N2N2/PPP2PPP/R1BQK2R b KQkq	Philidor Savunması	Philidor Savunması, Lion Varyantı, Bishop Sacrifice
r1bqk2r/pppnbBpp/5n2/4p3/4P3/2N2N2/PPP2PPP/R1BQK2R b KQkq	Philidor Savunması	Philidor Savunması, Lion Varyantı, Gecikmiş Bishop Sacrifice
r1bqk2r/pppnbpp1/3p1n1p/4p3/2BPP3/2N2N2/PPP2PPP/R1BQ1RK1 w kq	Philidor Savunması	Philidor Savunması, Lion Varyantı, Lion Claw, Bc4 ve h6 ile
r1bqk2r/pppnbppp/4pn2/3p2B1/3P4/2P1PN2/PP1N1PPP/R2QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
r1bqk2r/pppp1Bpp/2n2n2/2b1p1N1/4P3/8/PPPP1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Traxler Counterattack, Bishop Sacrifice Devam Yolu
r1bqk2r/pppp1Npp/2n2n2/2b1p3/2B1P3/8/PPPP1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Traxler Counterattack, Knight Sacrifice Devam Yolu
r1bqk2r/pppp1Npp/2n5/4p3/2B1n3/4K3/PPPP2PP/RNBQ3R b kq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Traxler Counterattack, King March Devam Yolu
r1bqk2r/pppp1p2/5n1p/4p1p1/2BnPP1B/8/PPP3PP/RN1Q1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano, Rosentreter Varyantı
r1bqk2r/pppp1pbp/2n3pn/4p3/2P5/2N3P1/PP1PPPBP/1RBQK1NR w Kkq	İngiliz Açılışı	İngiliz Açılışı, Kapalı, Taimanov Varyantı
r1bqk2r/pppp1pp1/2n2n1p/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/pppp1pp1/5n1p/4n3/2PN3B/2P5/P3PPPP/R2QKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı
r1bqk2r/pppp1ppp/1b5n/nP2N3/2B1P3/8/P1PP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Reddedilen Evans Gambiti, Lange Varyantı
r1bqk2r/pppp1ppp/2n1pn2/8/1bPP4/2N1P3/PP3PPP/R1BQKBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Rubinstein Sistemi, Taimanov Varyantı
r1bqk2r/pppp1ppp/2n1pn2/8/1bPP4/2N2N2/PPQ1PPPP/R1B1KB1R b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Zurich Varyantı
r1bqk2r/pppp1ppp/2n1pn2/8/1bPP4/2N5/PPQ1PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Zurich Varyantı
r1bqk2r/pppp1ppp/2n1pn2/8/1bPP4/5N2/PP1BPPPP/RN1QKB1R w KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması, Haiti Varyantı
r1bqk2r/pppp1ppp/2n2n2/1B2p3/1b2P3/2N2N2/PPPP1PPP/R1BQK2R w KQkq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Double Spanish
r1bqk2r/pppp1ppp/2n2n2/1Bb1p3/4P3/2N2N2/PPPP1PPP/R1BQK2R w KQkq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Klasik Varyant
r1bqk2r/pppp1ppp/2n2n2/1Bb1p3/4P3/2P2N2/PP1P1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Klasik Varyant, Zukertort Gambiti
r1bqk2r/pppp1ppp/2n2n2/1Bb1p3/4P3/3PBN2/PPP2PPP/RN1QK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Anti-Berlin Varyantı, Kaufmann Varyantı
r1bqk2r/pppp1ppp/2n2n2/1Bb1p3/4P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Beverwijk Varyantı
r1bqk2r/pppp1ppp/2n2n2/2b1P3/2Bp4/2P2N2/PP3PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Greco Gambiti, Modern Devam Yolu
r1bqk2r/pppp1ppp/2n2n2/2b1P3/2Bp4/5N2/PPP2PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Max Lange Atağı
r1bqk2r/pppp1ppp/2n2n2/2b1p1N1/2B1P3/8/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Traxler Counterattack
r1bqk2r/pppp1ppp/2n2n2/2b1p3/1PB1P3/2P2N2/P2P1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Bird Atağı
r1bqk2r/pppp1ppp/2n2n2/2b1p3/1PB1P3/5P2/P1PPN1PP/RNBQK2R b KQkq	Fil Açılışı	Fil Açılışı, Krejcik Gambiti
r1bqk2r/pppp1ppp/2n2n2/2b1p3/2B1P3/2N2N2/PPPP1PPP/R1BQK2R w KQkq	Dört At Açılışı	Dört At Açılışı, Italian Varyantı
r1bqk2r/pppp1ppp/2n2n2/2b1p3/2B1P3/2NP1N2/PPP2PPP/R1BQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Pianissimo, Italian Dört At Varyantı
r1bqk2r/pppp1ppp/2n2n2/2b1p3/2B1P3/2P2N2/PP1P1PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Albin Gambiti
r1bqk2r/pppp1ppp/2n2n2/2b1p3/2B1P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant
r1bqk2r/pppp1ppp/2n2n2/2b1p3/2B1P3/2PP1N2/PP3PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Giuoco Pianissimo
r1bqk2r/pppp1ppp/2n2n2/2b1p3/2B1P3/3P1N2/PPP2PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Pianissimo, Normal
r1bqk2r/pppp1ppp/2n2n2/2b1p3/2B1PP2/2P5/PP1PQ1PP/RNB1K1NR b KQkq	Fil Açılışı	Fil Açılışı, Lopez Gambiti
r1bqk2r/pppp1ppp/2n2n2/2b1p3/2BPP3/2P2N2/PP3PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Center Atağı
r1bqk2r/pppp1ppp/2n2n2/2b1p3/2BPP3/5N2/PPP2PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Deutz Gambiti
r1bqk2r/pppp1ppp/2n2n2/2b5/1PBpP3/2P2N2/P4PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Greco Gambiti, Dubov Italian
r1bqk2r/pppp1ppp/2n2n2/2b5/2BPP3/5N2/PP3PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Greco Gambiti, Traditional Devam Yolu
r1bqk2r/pppp1ppp/2n2n2/2b5/2BpP3/2P2N2/PP3PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Walbrodt-Baird Gambiti
r1bqk2r/pppp1ppp/2n2n2/2b5/2BpP3/5N2/PPP2PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Max Lange Atağı
r1bqk2r/pppp1ppp/2n2n2/3Np3/1b2P3/5N2/PPPP1PPP/R1BQKB1R w KQkq	Üç At Açılışı	Üç At Açılışı, Schlechter Varyantı
r1bqk2r/pppp1ppp/2n2n2/3Np3/1bP5/6P1/PP1PPPBP/R1BQK1NR b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Ters Kapalı Sicilian
r1bqk2r/pppp1ppp/2n2n2/4N3/1b1PP3/2N5/PPP2PPP/R1BQKB1R b KQkq	Dört At Açılışı	Dört At Açılışı, İskoç Varyantı, Krause Gambiti
r1bqk2r/pppp1ppp/2n2n2/4p3/1bB1P3/2NP4/PPP1NPPP/R1BQK2R b KQkq	Fil Açılışı	Fil Açılışı, Vienna Hybrid, Hromádka Varyantı
r1bqk2r/pppp1ppp/2n2n2/4p3/1bP5/2N2NP1/PP1PPP1P/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu
r1bqk2r/pppp1ppp/2n2n2/4p3/2P5/2b1PN2/PPQP1PPP/R1B1KB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Quiet Devam Yolu
r1bqk2r/pppp1ppp/2n2n2/8/1bB1P3/2N2N2/PP3PPP/R1BQK2R w KQkq	İskoç Açılışı	İskoç Açılışı, Göring Gambiti, Bardeleben Varyantı
r1bqk2r/pppp1ppp/2n2n2/8/1bBPP3/2N2N2/PP3PPP/R1BQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano, Greco Atağı
r1bqk2r/pppp1ppp/2n2n2/8/1bBPP3/5N2/PP3PPP/RNBQ1K1R b kq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano, Cracow Varyantı
r1bqk2r/pppp1ppp/2n2n2/b3p3/2BPP3/2P2N2/P4PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Laroche Varyantı
r1bqk2r/pppp1ppp/2n2n2/b7/2BpP3/2P2N2/P4PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Anderssen Savunması
r1bqk2r/pppp1ppp/2n4n/2b3NQ/2BpP3/8/PPP2PPP/RNB1K2R b KQkq	İskoç Açılışı	İskoç Açılışı, Vitzthum Atağı
r1bqk2r/pppp1ppp/2n5/2b1P3/2Bp2n1/2P2N2/PP3PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Max Lange Atağı, Krause Varyantı
r1bqk2r/pppp1ppp/2n5/2b1P3/2Bp2n1/5N2/PPP2PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Max Lange Atağı, Spielmann Savunması
r1bqk2r/pppp1ppp/2n5/2bBP3/8/2p2NK1/PP4PP/RNBQ3R b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Ghulam-Kassim Varyantı
r1bqk2r/pppp1ppp/2n5/2bPp3/4n3/2P2N2/PP3PPP/RNBQKB1R w KQkq	Ponziani Açılışı	Ponziani Açılışı, Vukovic Gambiti
r1bqk2r/pppp1ppp/2n5/3P4/2B1n3/2b2N2/PP3PPP/R1BQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Greco Gambiti, Moeller-Therkatz Atağı
r1bqk2r/pppp1ppp/2n5/8/1bBP4/2n2N2/PP3PPP/R1BQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Greco Gambiti, Greco Varyantı
r1bqk2r/pppp1ppp/2n5/8/2BP4/B1b2N2/P4PPP/R2Q1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Giuoco Piano, Aitken Varyantı
r1bqk2r/pppp1ppp/2n5/8/2BPn3/2b2N2/PP3PPP/R1BQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Greco Gambiti, Ana Devam Yolu
r1bqk2r/pppp1ppp/5n2/2b5/3nP3/5N2/PP2QPPP/RNB1KB1R w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Van Hooydoon Gambiti
r1bqk2r/pppp1ppp/5n2/3Pp3/1b1nP3/2N2N2/PPP2PPP/R1BQKB1R w KQkq	Dört At Açılışı	Dört At Açılışı, İskoç Varyantı, Oxford Gambiti
r1bqk2r/ppppbppp/2n2n2/4p3/2B1P3/3P1N2/PPP2PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Modern Fil Açılışı
r1bqk2r/ppppbppp/2n2n2/8/2BpP3/5N2/PPP2PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, de Riviere Savunması
r1bqk2r/ppppbppp/2n5/1B2P3/4n3/5N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Minckwitz Varyantı
r1bqk2r/ppppbppp/2n5/1B2p3/3Pn3/5N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Rio de Janeiro Varyantı
r1bqk2r/ppppbppp/2n5/4P3/2Bpn3/2P2N2/PP3PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Macar Savunması, Tartakower Varyantı
r1bqk2r/ppppbppp/2nn4/4N2Q/8/1BN5/PPPP1PPP/R1B1K2R b KQkq	Viyana Açılışı	Viyana Açılışı, Stanley Varyantı, Alekhine Varyantı
r1bqk2r/ppppnppp/2n5/b7/2BpP3/2P2N2/P4PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Mieses Savunması
r1bqkb1r/1p1n1ppp/p2ppn2/8/3NP3/2N5/PPP1BPPP/R1BQ1RK1 w kq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Scheveningen Varyantı
r1bqkb1r/1p2pppp/p1np1n2/8/2B1P3/2N2N2/PP3PPP/R1BQ1RK1 w kq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Klasik Dizilişi
r1bqkb1r/1p3ppp/p1n1pn2/3p4/2P1P3/N1N5/PP3PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı, Gary Gambiti
r1bqkb1r/1p3ppp/p1n2n2/2pp4/3P4/2N1PN2/PP2BPPP/R1BQK2R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tarrasch Savunması
r1bqkb1r/1p3ppp/p1nppn2/6B1/3NP3/2N5/PPPQ1PPP/R3KB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Neo-Modern Varyant, Early Deviations
r1bqkb1r/1p3ppp/p1nppn2/6B1/3NPP2/2N5/PPP3PP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Neo-Classical Savunması
r1bqkb1r/1pp2ppp/p1n2n2/3pp3/B3P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Central Karşı Gambiti
r1bqkb1r/1pp2ppp/p1n5/3pp3/B3n3/5N2/PPPP1PPP/RNBQR1K1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Skipworth Gambiti
r1bqkb1r/1pp2ppp/p1np1n2/4p3/B1P1P3/3P1N2/PP3PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Duras Varyantı
r1bqkb1r/1pp2ppp/p1np1n2/4p3/B3P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Steinitz Deferred
r1bqkb1r/1ppn1ppp/p3pn2/8/3P4/6P1/PPQ1PPBP/RNB1K1NR b KQkq	Catalan Açılışı	Catalan Açılışı, Açık Savunması, Alekhine Varyantı
r1bqkb1r/1ppp1p1p/p1n2np1/4p3/B3P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Brix Varyantı
r1bqkb1r/1ppp1ppp/p1B2n2/4p3/4P3/2N2N2/PPPP1PPP/R1BQK2R b KQkq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Ranken Varyantı
r1bqkb1r/1ppp1ppp/p1B2n2/4p3/4P3/5N2/PPPP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Bayreuth Varyantı
r1bqkb1r/1ppp1ppp/p1n2n2/4p3/B2PP3/5N2/PPP2PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Mackenzie Varyantı
r1bqkb1r/1ppp1ppp/p1n2n2/4p3/B3P3/2N2N2/PPPP1PPP/R1BQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Tarrasch Varyantı
r1bqkb1r/1ppp1ppp/p1n2n2/4p3/B3P3/2P2N2/PP1P1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Jaffe Gambiti
r1bqkb1r/1ppp1ppp/p1n2n2/4p3/B3P3/3P1N2/PPP2PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Anderssen Varyantı
r1bqkb1r/1ppp1ppp/p1n2n2/4p3/B3P3/5N2/PPPP1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması
r1bqkb1r/1ppp1ppp/p1n2n2/4p3/B3P3/5N2/PPPPQPPP/RNB1K2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Wormald Atağı
r1bqkb1r/1ppp1ppp/p1n5/1B2p3/3Pn3/5N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Rosenthal Varyantı
r1bqkb1r/1ppp1ppp/p1n5/4p3/B2Pn3/5N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık
r1bqkb1r/1ppp1ppp/p1n5/4p3/B3n3/2N2N2/PPPP1PPP/R1BQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Knorre Varyantı
r1bqkb1r/1ppp1ppp/p1n5/4p3/B3n3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık
r1bqkb1r/1ppp1ppp/p1n5/4p3/B3n3/5N2/PPPPQPPP/RNB2RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Tartakower Varyantı
r1bqkb1r/1ppp1ppp/p1n5/8/B2pn3/5N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Riga Varyantı
r1bqkb1r/1pppnppp/p1n5/4p3/B3P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Cozio Savunması
r1bqkb1r/2p1nppp/p7/1p1pP3/4n3/1B3N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Zukertort Varyantı
r1bqkb1r/2p2ppp/p1n5/1p1pP3/4n3/1B3N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık
r1bqkb1r/2p2ppp/p1n5/1p1pp3/2PPn3/1B3N2/PP3PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Harksen Gambiti
r1bqkb1r/2p2ppp/p1np1n2/1p2p3/4P3/1B3N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması
r1bqkb1r/2p2ppp/p1pp4/4p3/3Pn3/5N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Steinitz Deferred
r1bqkb1r/2p2ppp/p7/1p1p4/P2pn3/1BN5/1PP2PPP/R1BQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Berger Varyantı
r1bqkb1r/2p2ppp/p7/1p1pp3/P2nn3/1B3N2/1PP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Schlechter Savunması
r1bqkb1r/2p3pp/p1p5/3pPp2/4n3/2N2N2/PPP2PPP/R1BQR1K1 b kq	İspanyol Açılışı	İspanyol Açılışı, Steinitz Savunması Deferred, Boleslavsky Varyantı
r1bqkb1r/2pp1ppp/p1n5/1p1Pp3/B3n3/5N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Richter Varyantı
r1bqkb1r/2pp1ppp/p1n5/1p2N3/B2Pn3/8/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Friess Atağı
r1bqkb1r/2pp1ppp/p1n5/1p2p3/3Pn3/1B3N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık
r1bqkb1r/3n1ppp/p1p1pn2/1p6/3P4/2NBPN2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı
r1bqkb1r/3n1ppp/p1p1pn2/8/1p1PP3/2NB1N2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Pirc Varyantı
r1bqkb1r/3n1ppp/p3p3/1N2P3/3p2n1/3B1N2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Rabinovich Varyantı
r1bqkb1r/3n1ppp/p3pn2/1N2P3/3p4/3B1N2/PP3PPP/R1BQK2R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Blumenfeld Varyantı
r1bqkb1r/3n1ppp/p3pn2/1pp1P3/3P4/2NB1N2/PP3PPP/R1BQK2R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Old Varyantı
r1bqkb1r/3n1ppp/p3pn2/1pp5/3PP3/2NB1N2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı
r1bqkb1r/3n1ppp/p3pn2/1ppP4/4P3/2NB1N2/PP3PPP/R1BQK2R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Reynolds' Varyantı
r1bqkb1r/5p1p/p1np4/1B1Npp2/4P3/N7/PPP2PPP/R2QK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı, Sveshnikov Varyantı, Peresypkin Sacrifice
r1bqkb1r/5p1p/p1np4/1p1Npp2/4P3/N7/PPP2PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı, Sveshnikov Varyantı
r1bqkb1r/5ppp/4pn2/1p2N3/3p4/3B1Q2/PP3PPP/R1B1K2R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Stahlberg Varyantı
r1bqkb1r/5ppp/4pn2/1p2N3/3p4/3B4/PP3PPP/R1BQ1RK1 b kq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Sozin Varyantı
r1bqkb1r/5ppp/p1np1n2/1p1Np1B1/4P3/N7/PPP2PPP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı, Sveshnikov Varyantı, Chelyabinsk Varyantı
r1bqkb1r/5ppp/p1np1n2/1p2p1B1/4P3/N1N5/PPP2PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı, Sveshnikov Varyantı
r1bqkb1r/5ppp/p3pn2/1N2n3/3p4/3B1N2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Sozin Varyantı
r1bqkb1r/p1p2Np1/2n2n1p/1p1Pp3/8/8/PPPP1PPP/RNBQKB1R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Ulvestad Varyantı, Kurkin Gambiti
r1bqkb1r/p1p2ppp/2n2n2/1p1Pp1N1/2B5/8/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Ulvestad Varyantı
r1bqkb1r/p1p2ppp/8/1p1np3/3nN3/2P5/PP1P1PPP/RNBQKB1R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Fritz, Gruber Varyantı
r1bqkb1r/p1pp1ppp/2p2n2/4P3/8/8/PPP2PPP/RNBQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Mieses Varyantı
r1bqkb1r/p1pp1ppp/2p2n2/8/4P3/8/PPPN1PPP/R1BQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Tartakower Varyantı
r1bqkb1r/p2n1p2/2p1pn2/1p2P1B1/2pP4/2N2Q2/PP3PPP/R3KB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Botvinnik Varyantı, Szabo Varyantı
r1bqkb1r/p2n1p2/2p1pn2/1p2P1B1/2pP4/2N3P1/PP3P1P/R2QKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Botvinnik Varyantı, Lilienthal Varyantı
r1bqkb1r/p2n1ppp/1pp1pn2/3p4/2PP4/1PN1PN2/P1Q2PPP/R1B1KB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Stoltz Varyantı
r1bqkb1r/p2n1ppp/2p1pn2/1p6/2BP4/2N1PN2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı
r1bqkb1r/p2n1ppp/2p1pn2/8/1p1P4/2NBPN2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Lundin Varyantı
r1bqkb1r/p3pp1p/2pp1np1/4P3/2B5/2N5/PPP2PPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Magnus Smith Tuzağı
r1bqkb1r/p4pp1/2p2n1p/n3p1N1/8/8/PPPPBPPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Polerio Savunması, Suhle Savunması
r1bqkb1r/p4pp1/2p2n1p/n3p3/8/7N/PPPPBPPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Steinitz Varyantı
r1bqkb1r/p4ppp/2p2n2/n3p1N1/8/8/PPPPBPPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması
r1bqkb1r/p4ppp/2p2n2/nB2p1N1/8/5Q2/PPPP1PPP/RNB1K2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Polerio Savunması, Bogoljubow Varyantı
r1bqkb1r/p4ppp/5n2/np2p1N1/8/5Q2/PPPP1PPP/RNB1K2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Blackburne Varyantı
r1bqkb1r/pp1n1ppp/2n1p3/2PpP3/5P2/2N5/PPP3PP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Steinitz Varyantı
r1bqkb1r/pp1n1ppp/2n1p3/2ppP3/3P1P2/2N1BN2/PPP3PP/R2QKB1R b KQkq	Fransız Savunması	Fransız Savunması, Steinitz Varyantı, Boleslavsky Varyantı
r1bqkb1r/pp1n1ppp/2n1p3/2ppP3/3P4/2PB4/PP1N1PPP/R1BQK1NR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Kapalı Varyantı
r1bqkb1r/pp1n1ppp/2n1p3/3pP3/3P4/3B4/PP1NNPPP/R1BQK2R b KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Kapalı Varyantı, Ana Devam Yolu
r1bqkb1r/pp1n1ppp/2p1pn2/3p2B1/2PP4/2N1P3/PP3PPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Modern Varyant, Knight Savunması
r1bqkb1r/pp1n1ppp/2p1pn2/3p2B1/2PP4/2N1PN2/PP3PPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
r1bqkb1r/pp1n1ppp/2p1pn2/3p2B1/2PP4/4PN2/PP1N1PPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Capablanca Varyantı
r1bqkb1r/pp1n1ppp/2p1pn2/3p2B1/2PP4/P1N1P3/1P3PPP/R2QKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Capablanca Varyantı, Anti-Cambridge Springs Varyantı
r1bqkb1r/pp1n1ppp/2p1pn2/3p2B1/2PPP3/2N2N2/PP3PPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Alekhine Varyantı
r1bqkb1r/pp1n1ppp/2p1pn2/3p4/2PP4/2N1PN2/PP3PPP/R1BQKB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Normal Varyant
r1bqkb1r/pp1n1ppp/2p1pn2/3p4/2PP4/2N1PN2/PPQ2PPP/R1B1KB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Stoltz Varyantı
r1bqkb1r/pp1n1ppp/2p1pn2/3p4/2PP4/2NBPN2/PP3PPP/R1BQK2R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Ana Devam Yolu
r1bqkb1r/pp1n1ppp/2p1pn2/3p4/2PP4/4PN2/PP1N1PPP/R1BQKB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Quiet Varyantı
r1bqkb1r/pp1n1ppp/2p1pn2/3pN3/2PP4/2N1P3/PP3PPP/R1BQKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Rubinstein Sistemi
r1bqkb1r/pp1n1ppp/2p1pn2/8/2BP4/2N1PN2/PP3PPP/R1BQK2R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Semi-Meran Varyantı
r1bqkb1r/pp1n1ppp/2p2n2/3p4/2BQPP2/2N2N2/PPP3PP/R1B1K2R w KQkq	Aslan Savunması	Aslan Savunması, Anti-Philidor, Lion Cave, Lion Claw Gambiti
r1bqkb1r/pp1n1ppp/2p2n2/3pp3/2P5/1PN1PN2/P2P1PPP/R1BQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Gurevich Sistemi
r1bqkb1r/pp1n1ppp/4pn2/2pp2B1/3P4/2P1PN2/PP1N1PPP/R2QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
r1bqkb1r/pp1n1ppp/4pn2/2pp2B1/3P4/2P1PN2/PP3PPP/RN1QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
r1bqkb1r/pp1n1ppp/4pn2/2pp4/2PP4/3BPN2/PP1N1PPP/R1BQK2R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semmering Varyantı
r1bqkb1r/pp1npp1p/3p1np1/8/3NPP2/2N5/PPP3PP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Levenfish Varyantı, Ana Devam Yolu
r1bqkb1r/pp1npppp/2p2n2/3p4/2P5/2N1PN2/PPQP1PPP/R1B1KB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Gurevich Sistemi
r1bqkb1r/pp1npppp/2p2n2/8/3P4/5NN1/PPP2PPP/R1BQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Karpov Varyantı, Modern Varyant, Kasparov Atağı
r1bqkb1r/pp1p1ppp/2N1pn2/8/4P3/2N5/PPP2PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Dört At Varyantı, Değişim Varyantı
r1bqkb1r/pp1p1ppp/2N2n2/4p3/4P3/2N5/PPP2PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı, Değişim Varyantı
r1bqkb1r/pp1p1ppp/2n1p3/2pnP3/3P4/2P2N2/PP3PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Sherzer Varyantı
r1bqkb1r/pp1p1ppp/2n1pn2/2p5/2P5/2N2NP1/PP1PPP1P/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Dört At Varyantı, Keres-Parma Sistemi
r1bqkb1r/pp1p1ppp/2n1pn2/8/2PN4/2N5/PP2PPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Anti-Benoni Varyantı, Spielmann Savunması
r1bqkb1r/pp1p1ppp/2n1pn2/8/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Dört At Varyantı
r1bqkb1r/pp1p1ppp/2n2n2/4p3/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı
r1bqkb1r/pp1p1ppp/2n2n2/4p3/4P3/1NN5/PPP2PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı, Schlechter Varyantı
r1bqkb1r/pp1p1ppp/2n2n2/4p3/4P3/2N2N2/PPP2PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı, Retreat Varyantı
r1bqkb1r/pp1p1ppp/2n5/2ppP3/3P4/5N2/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Nimzowitsch Varyantı, Ana Devam Yolu
r1bqkb1r/pp1pnppp/2p2n2/1B2N3/4P3/3P4/PPP2PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Anti-Berlin Varyantı, Mortimer Tuzağı
r1bqkb1r/pp1ppppp/1nn5/2p1P3/8/1BP2N2/PP1P1PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Stoltz Atağı
r1bqkb1r/pp1ppppp/2n2n2/2p5/2P5/2N2N2/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Dört At Varyantı
r1bqkb1r/pp1ppppp/2n2n2/8/2B1P3/8/PPP2PPP/RNBQK1NR b KQkq	Sicilya Savunması	Sicilya Savunması, Coles Sicilian Gambiti
r1bqkb1r/pp1ppppp/2n2n2/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Açık
r1bqkb1r/pp1ppppp/2n5/2pnP3/8/N1P2N2/PP1P1PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Heidenfeld Varyantı
r1bqkb1r/pp2pp1p/2np1np1/6B1/3NP3/2N5/PPP2PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Ejderha Varyantı
r1bqkb1r/pp2pp1p/3p1np1/8/2PQP3/2N5/PP3PPP/R1B1KB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha, Maróczy Bind, Gurgenidze Varyantı
r1bqkb1r/pp2pp1p/3p1np1/8/3QP3/2N5/PPP1BPPP/R1B1K2R w KQkq	Sicilya Savunması	Sicilya Savunması, Klasik Varyant, Ejderha Transfer
r1bqkb1r/pp2pp2/2np1np1/7p/3NP3/2N1BP2/PPP3PP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Macar Ejderha
r1bqkb1r/pp2pppp/2n2n2/2pp4/3P1B2/4PN2/PPPN1PPP/R2QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Londra Sistemi
r1bqkb1r/pp2pppp/2n2n2/2pp4/3P4/5NP1/PPP1PPBP/RNBQ1RK1 b kq	Zukertort Açılışı	Zukertort Açılışı, Ters Grünfeld
r1bqkb1r/pp2pppp/2n2n2/2pp4/3P4/5NP1/PPP1PPBP/RNBQK2R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Ters Grünfeld
r1bqkb1r/pp2pppp/2n2n2/3p4/2PP4/2N5/PP3PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı, Modern Savunma
r1bqkb1r/pp2pppp/2n2n2/3p4/2Pp4/2N2NP1/PP2PP1P/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant
r1bqkb1r/pp2pppp/2n2n2/3p4/3P1B2/2PB4/PP3PPP/RN1QK1NR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Değişim Varyantı, Rubinstein Varyantı
r1bqkb1r/pp2pppp/2np1n2/6B1/3NP3/2N5/PPP2PPP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı
r1bqkb1r/pp2pppp/2np1n2/8/2BNP3/2N5/PPP2PPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Klasik Varyant, Sozin Atağı
r1bqkb1r/pp2pppp/2np1n2/8/3NP3/2N3P1/PPP2P1P/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Klasik Varyant, Fianchetto Varyantı
r1bqkb1r/pp2pppp/2np1n2/8/3NP3/2N5/PPP1BPPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Klasik Varyant
r1bqkb1r/pp2pppp/2np1n2/8/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Klasik Varyant
r1bqkb1r/pp2pppp/2np1n2/8/4P3/2N5/PPP1NPPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Spielmann Varyantı
r1bqkb1r/pp2pppp/2np4/8/3Pn3/5N2/PP2BPPP/RNBQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Gecikmiş Alapin Varyantı, Basman-Palatnik Gambiti
r1bqkb1r/pp2pppp/2p2n2/8/2BP4/8/PPP2PPP/R1BQK1NR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Karpov Varyantı, Tiviakov-Fischer Atağı
r1bqkb1r/pp2pppp/5n2/n2P2B1/2p5/2N5/PP3PPP/R2QKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov-Botvinnik, Herzog Savunması
r1bqkb1r/pp2pppp/n1p2n2/8/P1pP4/2N2N2/1P2PPPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Smyslov Varyantı
r1bqkb1r/pp3ppp/1nn1p3/3pP3/3P4/3B4/PP1NNPPP/R1BQK2R w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Leningrad Varyantı
r1bqkb1r/pp3ppp/1np1pn2/6N1/2BP4/8/PPP1QPPP/R1B1K1NR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Karpov Varyantı, Smyslov Varyantı
r1bqkb1r/pp3ppp/1np1pn2/6N1/3P4/1B6/PPP1QPPP/R1B1K1NR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Karpov Varyantı, Smyslov Varyantı, Ana Devam Yolu
r1bqkb1r/pp3ppp/2Np1n2/4p3/4P3/2N5/PPP1BPPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Boleslavsky Varyantı, Louma Varyantı
r1bqkb1r/pp3ppp/2Nppn2/6B1/4P3/2N5/PPP2PPP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Değişim Varyantı
r1bqkb1r/pp3ppp/2n1p3/2pn4/3P4/2N2NP1/PP2PPBP/R1BQK2R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması
r1bqkb1r/pp3ppp/2n1p3/2pn4/3P4/2NBPN2/PP3PPP/R1BQK2R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Ana Devam Yolu
r1bqkb1r/pp3ppp/2n1pn2/2Pp4/3P4/2N2N2/PP3PPP/R1BQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı
r1bqkb1r/pp3ppp/2n1pn2/2p5/2BP4/4PN2/PP3PPP/RNBQ1RK1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Steinitz Varyantı, Development Varyantı
r1bqkb1r/pp3ppp/2n1pn2/2pp2B1/3P4/2P1PN2/PP1N1PPP/R2QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
r1bqkb1r/pp3ppp/2n1pn2/2pp2B1/3P4/2P1PN2/PP3PPP/RN1QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
r1bqkb1r/pp3ppp/2n1pn2/2pp2B1/3P4/2PBPN2/PP3PPP/RN1QK2R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
r1bqkb1r/pp3ppp/2n1pn2/2pp4/2PP4/2N1PN2/PP3PPP/R1BQKB1R w KQkq	Tarrasch Savunması	Tarrasch Savunması, Simetrik Varyant
r1bqkb1r/pp3ppp/2n1pn2/2pp4/2PP4/2N2NP1/PP2PP1P/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması
r1bqkb1r/pp3ppp/2n1pn2/2pp4/2PP4/2NBPN2/PP3PPP/R1BQK2R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, e3 ile
r1bqkb1r/pp3ppp/2n1pn2/2pp4/2PP4/5NP1/PP2PPBP/RNBQK2R w KQkq	Catalan Açılışı	Catalan Açılışı, Tarrasch Savunması
r1bqkb1r/pp3ppp/2n1pn2/2pp4/3P1B2/2P1PN2/PP1N1PPP/R2QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Londra Sistemi
r1bqkb1r/pp3ppp/2n1pn2/2pp4/3P4/1P1BPN2/PBP2PPP/RN1QK2R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi
r1bqkb1r/pp3ppp/2n1pn2/2pp4/3P4/1P2PN2/PBP2PPP/RN1QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi
r1bqkb1r/pp3ppp/2n1pn2/2pp4/3P4/1P2PN2/PBPN1PPP/R2QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi
r1bqkb1r/pp3ppp/2n1pn2/3p2B1/2PP4/2N5/PP3PPP/R2QKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı, Modern Savunma, Carlsbad Devam Yolu
r1bqkb1r/pp3ppp/2n2n2/2pp4/3P4/2N1PN2/PP3PPP/R1BQKB1R w KQkq	Tarrasch Savunması	Tarrasch Savunması, Simetrik Varyant
r1bqkb1r/pp3ppp/2n2n2/2pp4/3P4/2N2NP1/PP2PP1P/R1BQKB1R w KQkq	Tarrasch Savunması	Tarrasch Savunması, Prague Varyantı
r1bqkb1r/pp3ppp/2np1n2/4p3/3NP3/2N5/PPP1BPPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Boleslavsky Varyantı
r1bqkb1r/pp3ppp/2np1n2/4p3/4P3/1NN5/PPP1BPPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Boleslavsky Varyantı
r1bqkb1r/pp3ppp/2nppn2/1B4B1/3NP3/2N5/PPP2PPP/R2QK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Vitolins Varyantı
r1bqkb1r/pp3ppp/2nppn2/1N6/4P3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Dört At Varyantı, Sveshnikov Transfer
r1bqkb1r/pp3ppp/2nppn2/6B1/3NP3/2N5/PPP2PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı
r1bqkb1r/pp3ppp/2nppn2/6B1/3NP3/2N5/PPPQ1PPP/R3KB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Traditional Varyantı
r1bqkb1r/pp3ppp/2nppn2/6B1/3NP3/2NQ4/PPP2PPP/R3KB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı
r1bqkb1r/pp3ppp/2nppn2/6B1/4P3/1NN5/PPP2PPP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Podebrady Varyantı
r1bqkb1r/pp3ppp/2nppn2/8/2BNP3/2N1B3/PPP2PPP/R2QK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Sozin Atağı, Ana Devam Yolu
r1bqkb1r/pp3ppp/2nppn2/8/2BNP3/2N5/PPP2PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Sozin Atağı, Leonhardt Varyantı
r1bqkb1r/pp3ppp/2nppn2/8/3NP3/2N5/PPP1BPPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Modern Varyant
r1bqkb1r/ppn1pppp/2n5/2p5/8/2N2NP1/PP1PPPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Rubinstein Varyantı
r1bqkb1r/ppp1p1pp/2np1n2/5p2/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Hollanda Savunması	Hollanda Savunması, Krause Varyantı
r1bqkb1r/ppp1pppp/1nn5/4P3/2PP4/4B3/PP4PP/RN1QKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Dört Piyon Atağı, Ana Devam Yolu
r1bqkb1r/ppp1pppp/2n2n2/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Bogoljubow Varyantı, Vehre Varyantı
r1bqkb1r/ppp1pppp/2n2n2/8/2pP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması, Modern Gambiti
r1bqkb1r/ppp1pppp/2n2n2/8/3P4/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Pietrowsky Savunması
r1bqkb1r/ppp1pppp/2n2n2/8/3Pp3/2N2P2/PPP3PP/R1BQKBNR w KQkq	Reddedilen Blackmar-Diemer Gambiti	Reddedilen Blackmar-Diemer Gambiti, Lamb Savunması
r1bqkb1r/ppp1pppp/2nP3n/8/3P4/5N1P/PPP2PP1/RNBQKB1R b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, El Columpio Savunması, Değişim Varyantı
r1bqkb1r/ppp1pppp/2np3n/1B2P3/3P4/5N1P/PPP2PP1/RNBQK2R b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, El Columpio Savunması, Pin Varyantı
r1bqkb1r/ppp1pppp/2np4/3nP3/3P4/5N2/PPP2PPP/RNBQKB1R w KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Larsen-Haakert Varyantı
r1bqkb1r/ppp1pppp/2npP2n/8/3P4/5N1P/PPP2PP1/RNBQKB1R b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, El Columpio Savunması, El Columpio Gambiti
r1bqkb1r/ppp2Npp/2n5/3np3/2B5/8/PPPP1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Fried Liver Atağı
r1bqkb1r/ppp2pp1/2np1n1p/4p3/2B1P3/3P1N2/PPP2PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Modern Fil Açılışı
r1bqkb1r/ppp2ppp/1nn5/4p3/8/2N2NP1/PP1PPPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu, Nb6 ile
r1bqkb1r/ppp2ppp/2Bp1n2/4p3/4P3/3P1N2/PPP2PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Anti-Berlin Varyantı, Anderssen Varyantı
r1bqkb1r/ppp2ppp/2n1pn2/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması
r1bqkb1r/ppp2ppp/2n1pn2/3p4/2PP4/P1N2N2/1P2PPPP/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması
r1bqkb1r/ppp2ppp/2n1pn2/3p4/3PP3/5N2/PPPN1PPP/R1BQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Guimard Savunması, Ana Devam Yolu
r1bqkb1r/ppp2ppp/2n1pn2/3p4/4P3/3P1N2/PPPNBPPP/R1BQK2R b KQkq	Fransız Savunması	Fransız Savunması, Ters Philidor Dizilişi
r1bqkb1r/ppp2ppp/2n2n2/3p2B1/3P4/2N5/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Değişim Varyantı, Bogoljubow Varyantı
r1bqkb1r/ppp2ppp/2n2n2/3pp1N1/2B1P3/8/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Knight Atağı, Normal Varyant
r1bqkb1r/ppp2ppp/2n2n2/3pp3/4P3/2PP1N2/PP1N1PPP/R1BQKB1R b KQkq	Ponziani Açılışı	Ponziani Açılışı, Jaenisch Counterattack
r1bqkb1r/ppp2ppp/2n2n2/3pp3/4P3/2PP1N2/PP3PPP/RNBQKB1R w KQkq	Ponziani Açılışı	Ponziani Açılışı, Jaenisch Counterattack
r1bqkb1r/ppp2ppp/2n2n2/3pp3/4P3/3P1N2/PPPNBPPP/R1BQK2R b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Tayler Açılışı, Inverted Hanham
r1bqkb1r/ppp2ppp/2n2n2/3pp3/Q3P3/2P2N2/PP1P1PPP/RNB1KB1R w KQkq	Ponziani Açılışı	Ponziani Açılışı, Leonhardt Varyantı
r1bqkb1r/ppp2ppp/2n5/1B1pP3/3pn3/5N2/PPP2PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Max Lange Atağı
r1bqkb1r/ppp2ppp/2n5/3np1N1/2BP4/8/PPP2PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Lolli Atağı
r1bqkb1r/ppp2ppp/2n5/3np3/8/3P1NP1/PP2PPBP/RNBQK2R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu
r1bqkb1r/ppp2ppp/2n5/3np3/8/5NP1/PP1PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu
r1bqkb1r/ppp2ppp/2n5/3p4/2Bpn3/2N2N2/PPP2PPP/R1BQR1K1 b kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Canal Varyantı
r1bqkb1r/ppp2ppp/2n5/3p4/3Pn3/3B1N2/PPP2PPP/RNBQK2R w KQkq	Petrov Savunması	Petrov Savunması, Klasik Atak, Mason-Showalter Varyantı
r1bqkb1r/ppp2ppp/2n5/3pp3/2B1N3/5N2/PPPP1PPP/R1BQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması
r1bqkb1r/ppp2ppp/2n5/4p3/8/2P2NP1/P1PP1PBP/R1BQK2R b KQkq	Dört At Açılışı	Dört At Açılışı, Glek Sistemi
r1bqkb1r/ppp2ppp/2np1n2/1B2p3/2P1P3/3P1N2/PP3PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Anti-Berlin Varyantı, Duras Varyantı
r1bqkb1r/ppp2ppp/2np1n2/1B2p3/4P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Improved Steinitz Savunması
r1bqkb1r/ppp2ppp/2np1n2/4p3/2BPP3/5N2/PPP2PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İskoç Invitation (ret)
r1bqkb1r/ppp2ppp/2np1n2/4p3/2P5/1PN1P3/P2P1PPP/R1BQKBNR w KQkq	Amsterdam Atağı	Amsterdam Atağı
r1bqkb1r/ppp2ppp/2np1n2/4p3/4P3/P1N2N1P/1PPP1PP1/R1BQKB1R b KQkq	Dört At Açılışı	Dört At Açılışı, Gunsberg Varyantı, Provincial Açılışı
r1bqkb1r/ppp2ppp/2np1n2/8/2BpP3/5N2/PPP2PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Janowski Savunması
r1bqkb1r/ppp2ppp/2p2n2/8/4P3/8/PPPP1PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması, Kabul Edilen Stafford Gambiti
r1bqkb1r/ppp2ppp/2p5/4P3/4n3/5N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, l'Hermet Varyantı, Westerinen Devam Yolu
r1bqkb1r/ppp2ppp/4pn2/4N3/3P4/8/PPP2PPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Rubinstein Varyantı, Capablanca Devam Yolu
r1bqkb1r/ppp2ppp/4pn2/8/3P4/2P2N2/PP3PPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Rubinstein Varyantı, Kasparov Atağı
r1bqkb1r/ppp2ppp/5n2/3Pp1N1/1nB5/8/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Kloss Gambiti
r1bqkb1r/ppp2ppp/5n2/3Pp1N1/2Bn4/8/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Fritz Varyantı
r1bqkb1r/ppp2ppp/5n2/n2Pp1N1/2B5/3P4/PPP2PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Polerio Savunması, Kieseritzky Varyantı
r1bqkb1r/ppp2ppp/5n2/n2Pp1N1/2B5/8/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Polerio Savunması
r1bqkb1r/ppp2ppp/5n2/nB1Pp1N1/8/8/PPPP1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Polerio Savunması, Bishop Check Devam Yolu
r1bqkb1r/ppp4p/2n2ppn/3pp3/2B1P3/3P1Q2/PPP1NPPP/RNB1K2R w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Wayward Queen Atağı, Mellon Gambiti
r1bqkb1r/pppn1pp1/4pn1p/8/2pP3B/2N2N2/PP2PPPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Knight Savunması, Alekhine Gambiti
r1bqkb1r/pppn1ppp/2np4/1B2p3/3PP3/5N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı Berlin Savunması, Chigorin Varyantı
r1bqkb1r/pppn1ppp/3p1n2/4p3/2PP4/2NBP3/PP3PPP/R1BQK1NR b KQkq	Eski Hint Savunması	Eski Hint Savunması, Duz-Khotimirsky Varyantı
r1bqkb1r/pppn1ppp/3p1n2/4p3/2PPP3/2N2N2/PP3PPP/R1BQKB1R b KQkq	Eski Hint Savunması	Eski Hint Savunması, Normal Varyant
r1bqkb1r/pppn1ppp/3p1n2/4p3/3PP1P1/2N2N2/PPP2P1P/R1BQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Lion Varyantı, Shirov Gambiti
r1bqkb1r/pppn1ppp/3p1n2/4p3/3PP3/2N2N2/PPP2PPP/R1BQKB1R w KQkq	Philidor Savunması	Philidor Savunması, Lion Varyantı
r1bqkb1r/pppn1ppp/3p1n2/4p3/3PPP2/2N5/PPP3PP/R1BQKBNR w KQkq	Aslan Savunması	Aslan Savunması, Anti-Philidor, Lion Cave
r1bqkb1r/pppn1ppp/4pn2/3p2B1/2PP4/2N1P3/PP3PPP/R2QKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Modern Varyant, Knight Savunması
r1bqkb1r/pppn1ppp/4pn2/3p2B1/2PP4/2N5/PP2PPPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Modern Varyant, Knight Savunması
r1bqkb1r/pppn1ppp/4pn2/3p2B1/3P4/3BPN2/PPP2PPP/RN1QK2R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
r1bqkb1r/pppn1ppp/4pn2/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Barmen Varyantı
r1bqkb1r/pppn1ppp/4pn2/8/2QP4/6P1/PP2PPBP/RNB1K1NR b KQkq	Catalan Açılışı	Catalan Açılışı, Açık Savunması
r1bqkb1r/pppn1ppp/5n2/3p4/3P1B2/2N2N2/PP2PPPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Sämisch Varyantı
r1bqkb1r/pppnpp1p/5np1/3p2B1/3P4/2N2N2/PPP1PPPP/R2QKB1R w KQkq	Richter-Veresov Atağı	Richter-Veresov Atağı, İki At Sistemi, Grünfeld Savunması
r1bqkb1r/pppnpppp/3p1n2/8/3PP1P1/2N5/PPP2P1P/R1BQKBNR b KQkq	Aslan Savunması	Aslan Savunması, Bayonet Atağı
r1bqkb1r/pppnpppp/3p1n2/8/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Aslan Savunması	Aslan Savunması
r1bqkb1r/pppnpppp/3p1n2/8/3PPP2/2N5/PPP3PP/R1BQKBNR b KQkq	Aslan Savunması	Aslan Savunması, Anti-Philidor
r1bqkb1r/pppnpppp/5n2/3p2B1/3P4/2N2N2/PPP1PPPP/R2QKB1R b KQkq	Richter-Veresov Atağı	Richter-Veresov Atağı, İki At Sistemi
r1bqkb1r/pppnpppp/5n2/8/3P4/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Schlutter Savunması
r1bqkb1r/pppp1Bpp/2n5/4p3/4n3/2N2N2/PPPP1PPP/R1BQK2R b KQkq	Dört At Açılışı	Dört At Açılışı, Italian Varyantı, Noa Gambiti
r1bqkb1r/pppp1ppp/2n1pn2/8/2P1P3/2N5/PP1P1PPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Mikenas-Carls Varyantı
r1bqkb1r/pppp1ppp/2n2n2/1B2N3/4P3/8/PPPP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Halloween Atağı
r1bqkb1r/pppp1ppp/2n2n2/1B2p3/4P3/2N2N2/PPPP1PPP/R1BQK2R b KQkq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı
r1bqkb1r/pppp1ppp/2n2n2/1B2p3/4P3/3P1N2/PPP2PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Anti-Berlin Varyantı
r1bqkb1r/pppp1ppp/2n2n2/1B2p3/4P3/5N2/PPPP1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması
r1bqkb1r/pppp1ppp/2n2n2/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması
r1bqkb1r/pppp1ppp/2n2n2/1B6/3pP3/5N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Nyholm Atağı
r1bqkb1r/pppp1ppp/2n2n2/3N4/3pP3/5N2/PPP2PPP/R1BQKB1R b KQkq	Dört At Açılışı	Dört At Açılışı, İskoç Varyantı, Belgrade Gambiti
r1bqkb1r/pppp1ppp/2n2n2/3Np3/4P3/5N2/PPPP1PPP/R1BQKB1R b KQkq	Dört At Açılışı	Dört At Açılışı, Naroditsky Varyantı
r1bqkb1r/pppp1ppp/2n2n2/4N3/2P1P3/8/PP1P1PPP/RNBQKB1R b KQkq	Dresden Açılışı	Dresden Açılışı, The Goblin
r1bqkb1r/pppp1ppp/2n2n2/4N3/4P3/2N5/PPPP1PPP/R1BQKB1R b KQkq	Dört At Açılışı	Dört At Açılışı, Halloween Gambiti
r1bqkb1r/pppp1ppp/2n2n2/4N3/4P3/8/PPPP1PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması, Stafford Gambiti
r1bqkb1r/pppp1ppp/2n2n2/4P3/2Bp4/5N2/PPP2PPP/RNBQK2R b KQkq	İskoç Açılışı	İskoç Açılışı, İskoç Gambiti, İlerleme Varyantı
r1bqkb1r/pppp1ppp/2n2n2/4P3/3N4/8/PPP2PPP/RNBQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Alekhine Gambiti
r1bqkb1r/pppp1ppp/2n2n2/4P3/3p4/5N2/PPP1BPPP/RNBQK2R b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Tayler Açılışı, Basman Gambiti
r1bqkb1r/pppp1ppp/2n2n2/4p1N1/2B1P3/8/PPPP1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Knight Atağı
r1bqkb1r/pppp1ppp/2n2n2/4p3/2B1P3/2N2N2/PPPP1PPP/R1BQK2R b KQkq	Dört At Açılışı	Dört At Açılışı, Italian Varyantı
r1bqkb1r/pppp1ppp/2n2n2/4p3/2B1P3/2N5/PPPP1PPP/R1BQK1NR w KQkq	Viyana Açılışı	Viyana Açılışı, Stanley Varyantı, Üç At Varyantı
r1bqkb1r/pppp1ppp/2n2n2/4p3/2B1P3/2NP4/PPP2PPP/R1BQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Vienna Hybrid
r1bqkb1r/pppp1ppp/2n2n2/4p3/2B1P3/2P2N2/PP1P1PPP/RNBQK2R b KQkq	Ponziani Açılışı	Ponziani Açılışı, Neumann Gambiti
r1bqkb1r/pppp1ppp/2n2n2/4p3/2B1P3/3P1N2/PPP2PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Modern Fil Açılışı
r1bqkb1r/pppp1ppp/2n2n2/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması
r1bqkb1r/pppp1ppp/2n2n2/4p3/2BPP3/5N2/PPP2PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Açık Varyantı
r1bqkb1r/pppp1ppp/2n2n2/4p3/2P1P3/2N2N2/PP1P1PPP/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Dört At Sistemi, Nimzowitsch Varyantı
r1bqkb1r/pppp1ppp/2n2n2/4p3/2P5/1P6/PB1PPPPP/RN1QKBNR w KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Modern Varyant
r1bqkb1r/pppp1ppp/2n2n2/4p3/2P5/2N1PN2/PP1P1PPP/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Quiet Devam Yolu
r1bqkb1r/pppp1ppp/2n2n2/4p3/2P5/2N2N2/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı
r1bqkb1r/pppp1ppp/2n2n2/4p3/2P5/2N2NP1/PP1PPP1P/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu
r1bqkb1r/pppp1ppp/2n2n2/4p3/2P5/2NP1N2/PP2PPPP/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Flexible Devam Yolu
r1bqkb1r/pppp1ppp/2n2n2/4p3/2P5/P1N2N2/1P1PPPPP/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Korchnoi Devam Yolu
r1bqkb1r/pppp1ppp/2n2n2/4p3/3PP3/2N2N2/PPP2PPP/R1BQKB1R b KQkq	Dört At Açılışı	Dört At Açılışı, İskoç Varyantı
r1bqkb1r/pppp1ppp/2n2n2/4p3/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Breyer Varyantı
r1bqkb1r/pppp1ppp/2n2n2/4p3/3PP3/5N2/PPP1BPPP/RNBQK2R b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Tayler Açılışı
r1bqkb1r/pppp1ppp/2n2n2/4p3/3PP3/5N2/PPP1QPPP/RNB1KB1R b KQkq	Petrov Savunması	Petrov Savunması, Moody Gambiti
r1bqkb1r/pppp1ppp/2n2n2/4p3/4P3/2N2N2/PPPP1PPP/R1BQKB1R w KQkq	Dört At Açılışı	Dört At Açılışı
r1bqkb1r/pppp1ppp/2n2n2/4p3/4P3/2N2NP1/PPPP1P1P/R1BQKB1R b KQkq	Dört At Açılışı	Dört At Açılışı, Glek Sistemi
r1bqkb1r/pppp1ppp/2n2n2/4p3/4P3/2P2N2/PP1P1PPP/RNBQKB1R w KQkq	Ponziani Açılışı	Ponziani Açılışı, Jaenisch Counterattack
r1bqkb1r/pppp1ppp/2n2n2/4p3/4P3/2PP1N2/PP3PPP/RNBQKB1R b KQkq	Ponziani Açılışı	Ponziani Açılışı, Jaenisch Counterattack
r1bqkb1r/pppp1ppp/2n2n2/4p3/4P3/P1N2N2/1PPP1PPP/R1BQKB1R b KQkq	Dört At Açılışı	Dört At Açılışı, Gunsberg Varyantı
r1bqkb1r/pppp1ppp/2n2n2/6N1/2BpP3/8/PPP2PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Perreux Varyantı
r1bqkb1r/pppp1ppp/2n2n2/8/2BpP3/5N2/PPP2PPP/RNBQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti
r1bqkb1r/pppp1ppp/2n2n2/8/2BpP3/5N2/PPP2PPP/RNBQK2R w KQkq	İskoç Açılışı	İskoç Açılışı, İskoç Gambiti, Dubois Réti Savunması
r1bqkb1r/pppp1ppp/2n2n2/8/2PPp3/2N2N2/PP2PPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Bradley Beach Varyantı
r1bqkb1r/pppp1ppp/2n2n2/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Schmidt Varyantı
r1bqkb1r/pppp1ppp/2n2n2/8/3pP3/2N2N2/PPP2PPP/R1BQKB1R w KQkq	Dört At Açılışı	Dört At Açılışı, İskoç Varyantı (kabul)
r1bqkb1r/pppp1ppp/2n2n2/8/4P3/4Q3/PPP2PPP/RNB1KBNR w KQkq	Merkez Açılışı	Merkez Açılışı, Berger Varyantı
r1bqkb1r/pppp1ppp/2n5/1B2p3/4P1n1/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Fishing Pole Varyantı
r1bqkb1r/pppp1ppp/2n5/1B2p3/4n3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Kabul Edilen Rio Gambiti
r1bqkb1r/pppp1ppp/2n5/2n1P3/3N4/8/PPP1QPPP/RNB1KB1R w KQkq	Petrov Savunması	Petrov Savunması, Modern Atak, Bardeleben Varyantı
r1bqkb1r/pppp1ppp/2n5/4P3/2Bp2n1/5N2/PPP2PPP/RNBQK2R w KQkq	İskoç Açılışı	İskoç Açılışı, İskoç Gambiti, Kingside Varyantı
r1bqkb1r/pppp1ppp/2n5/4p1N1/2B1n3/8/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Ponziani-Steinitz Gambiti
r1bqkb1r/pppp1ppp/2n5/4p3/2B1nP2/2N2N2/PPPP2PP/R1BQK2R b KQkq	Viyana Açılışı	Viyana Açılışı, Stanley Varyantı, Bronstein Gambiti
r1bqkb1r/pppp1ppp/2n5/4p3/3Pn3/3B1N2/PPP2PPP/RNBQK2R w KQkq	Petrov Savunması	Petrov Savunması, Modern Atak, Murrey Varyantı
r1bqkb1r/pppp1ppp/2n5/8/2Bpn3/2N2N2/PPP2PPP/R1BQ1RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Nakhmanson Gambiti
r1bqkb1r/pppp1ppp/2n5/8/2Bpn3/5N2/PPP2PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Kabul Edilen Double Gambiti
r1bqkb1r/pppp1ppp/2n5/8/3Nn3/2N5/PPP2PPP/R1BQKB1R w KQkq	Dört At Açılışı	Dört At Açılışı, İskoç Varyantı, Schmid Savunması
r1bqkb1r/pppp1ppp/2nn4/1B2P3/8/5N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık Berlin Savunması, l'Hermet Varyantı
r1bqkb1r/pppp1ppp/2nn4/1B2p3/3P4/5N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, l'Hermet Varyantı
r1bqkb1r/pppp1ppp/2nn4/4p2Q/3P4/1BN5/PPP2PPP/R1B1K1NR b KQkq	Viyana Açılışı	Viyana Açılışı, Adams' Gambiti
r1bqkb1r/pppp1ppp/2nn4/4p3/B2P4/5N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık Berlin Savunması, Showalter Varyantı
r1bqkb1r/pppp1ppp/5n2/1B2p3/3NP3/2N5/PPPP1PPP/R1BQK2R b KQkq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Rubinstein Varyantı (kabul)
r1bqkb1r/pppp1ppp/5n2/1B2p3/3nP3/2N2N2/PPPP1PPP/R1BQ1RK1 b kq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Rubinstein Varyantı, Henneberger Varyantı
r1bqkb1r/pppp1ppp/5n2/1B2p3/3nP3/2N2N2/PPPP1PPP/R1BQK2R w KQkq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Rubinstein Varyantı
r1bqkb1r/pppp1ppp/5n2/4p3/3nP3/2N2N2/PPPPBPPP/R1BQK2R b KQkq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Rubinstein Varyantı
r1bqkb1r/pppp2pp/2n2n2/1B2p3/4N3/5N2/PPPP1PPP/R1BQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Schliemann Savunması, Tartakower Varyantı
r1bqkb1r/pppp2pp/2n5/3N1p2/3pn3/5N2/PPP1QPPP/R1B1KB1R w KQkq	Dört At Açılışı	Dört At Açılışı, İskoç Varyantı, Belgrade Gambiti, Modern Savunma
r1bqkb1r/ppppnp1p/2n3p1/1B2p3/4P3/2N2N2/PPPP1PPP/R1BQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Cozio Savunması, Paulsen Varyantı
r1bqkb1r/ppppnppp/2n5/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Cozio Savunması
r1bqkb1r/ppppnppp/2n5/4P3/8/5N2/PPP1PPPP/RNBQKB1R w KQkq	Englund Gambiti	Englund Gambiti, Zilbermints Gambiti
r1bqkb1r/ppppnppp/2n5/4p3/4P3/2P2N2/PP1P1PPP/RNBQKB1R w KQkq	Ponziani Açılışı	Ponziani Açılışı, Réti Varyantı
r1bqkb1r/ppppnppp/5n2/1B2p3/4P3/3P1N2/PPP2PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Anti-Berlin Varyantı, Mortimer Varyantı
r1bqkb1r/ppppnppp/8/1B6/3pP3/8/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Bird Varyantı, Paulsen Varyantı
r1bqkb1r/pppppppp/2n2n2/8/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Meksika Savunması	Meksika Savunması
r1bqkb1r/pppppppp/2n2n2/8/8/2N2N2/PPPPPPPP/R1BQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı
r1bqkb1r/pppppppp/2n5/4P3/6n1/5N2/PPPP1PPP/RNBQKB1R w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, El Columpio Savunması
r1bqkb1r/pppppppp/5n2/3Pn3/2P2P2/8/PP2P1PP/RNBQKBNR b KQkq	Meksika Savunması	Meksika Savunması, Horsefly Gambiti
r1bqkb1r/pppppppp/n6n/8/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Drunken Cavalry Varyantı
r1bqkbnr/1p1p1ppp/p1n1p3/8/2B1P3/2N2N2/PP3PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Paulsen Dizilişi
r1bqkbnr/1p1p1ppp/p1n1p3/8/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı
r1bqkbnr/1p1p1ppp/p1n5/4p3/2PNP3/8/PP3PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Maróczy Bind, Geller Devam Yolu
r1bqkbnr/1pp1pppp/p1n5/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Bogoljubow Varyantı, Brandics Gambiti
r1bqkbnr/1pp2ppp/p1np4/4p3/B1P1P3/5N2/PP1P1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r1bqkbnr/1pp2ppp/p1np4/4p3/B3P3/2N2N2/PPPP1PPP/R1BQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r1bqkbnr/1pp2ppp/p1np4/4p3/B3P3/2P2N2/PP1P1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r1bqkbnr/1pp2ppp/p1np4/4p3/B3P3/5N2/PPPP1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r1bqkbnr/1pp2ppp/p1np4/4p3/B3P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r1bqkbnr/1pp2ppp/p1p5/4p3/4P3/2N2N2/PPPP1PPP/R1BQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı, Keres Varyantı
r1bqkbnr/1pp2ppp/p1p5/4p3/4P3/5N2/PPPP1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı, Normal Varyant
r1bqkbnr/1pp3pp/p1np4/4pp2/B3P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması, Siesta Varyantı
r1bqkbnr/1pp3pp/p1p2p2/4p3/4P3/2NP1N2/PPP2PPP/R1BQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı, Romanovsky Varyantı
r1bqkbnr/1pp3pp/p1p2p2/4p3/4P3/5N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı, Gligoric Varyantı
r1bqkbnr/1ppp1p1p/p1n3p1/4p3/B3P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Fianchetto Savunması Deferred
r1bqkbnr/1ppp1ppp/2n5/pB2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Bulgarian Varyantı
r1bqkbnr/1ppp1ppp/p1B5/4p3/4P3/5N2/PPPP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı
r1bqkbnr/1ppp1ppp/p1n5/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması
r1bqkbnr/1ppp1ppp/p7/4p3/B2nP3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Bird Savunması Deferred
r1bqkbnr/1ppp2pp/p1n5/4pP2/B7/5N2/PPPP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Schliemann Savunması Deferred, Jaenisch Gambiti Deferred
r1bqkbnr/1ppp2pp/p1n5/4pp2/B3P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Schliemann Savunması Deferred
r1bqkbnr/1ppppppp/2n5/p7/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Ware Savunması	Ware Savunması, Snagglepuss Savunması
r1bqkbnr/1ppppppp/p1n5/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Woodchuck Varyantı
r1bqkbnr/2p2ppp/p1pp4/4p3/3PP3/5N2/PPP2PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r1bqkbnr/2p3pp/p1pp1p2/4p3/3PP3/5N2/PPP2PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r1bqkbnr/2pp1Bpp/p7/np2p3/4P3/5N2/PPPP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Norwegian Varyantı, Nightingale Gambiti
r1bqkbnr/2pp1ppp/p1n5/1p2p3/B3P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Caro Varyantı
r1bqkbnr/2pp1ppp/p1p5/4p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı, Lutikov Varyantı
r1bqkbnr/2pp1ppp/p7/np2p3/4P3/1B3N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Norwegian Varyantı
r1bqkbnr/5ppp/p1npp3/1p6/2B1P3/2N2N2/PP2QPPP/R1B2RK1 w kq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Sozin Dizilişi
r1bqkbnr/5ppp/p2p4/1pp5/3QP3/1B6/PPP2PPP/RNB1K2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Noah Ark Tuzağı
r1bqkbnr/p1pnpppp/1p6/3p4/P2P4/2N5/1PP1PPPP/R1BQKBNR w KQkq	Ware Açılışı	Ware Açılışı, Cologne Gambiti
r1bqkbnr/p1pp1ppp/1pn5/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Rotary-Albany Gambiti
r1bqkbnr/p2ppppp/1pn5/2P5/4P3/8/PPP2PPP/RNBQKBNR w KQkq	Owen Savunması	Owen Savunması, Hekili-Loa Gambiti
r1bqkbnr/p4ppp/2n5/1pP5/N2p4/5N2/PP2PPPP/R1BQKB1R w KQkq	Tarrasch Savunması	Tarrasch Savunması, Grünfeld Gambiti
r1bqkbnr/pp1n1ppp/2pp4/4p1N1/2BPP3/8/PPP2PPP/RNBQK2R b KQkq	Philidor Savunması	Philidor Savunması, Hanham, Kmoch Varyantı
r1bqkbnr/pp1n1ppp/2pp4/4p3/2BPP3/2N2N2/PPP2PPP/R1BQK2R b KQkq	Philidor Savunması	Philidor Savunması, Hanham Varyantı, Schlechter Varyantı
r1bqkbnr/pp1n1ppp/2pp4/4p3/2BPP3/2P2N2/PP3PPP/RNBQK2R b KQkq	Philidor Savunması	Philidor Savunması, Hanham Varyantı, Delmar Varyantı
r1bqkbnr/pp1n1ppp/2pp4/4p3/2BPP3/5N2/PPP2PPP/RNBQ1RK1 b kq	Philidor Savunması	Philidor Savunması, Hanham Varyantı, Krause Varyantı
r1bqkbnr/pp1npppp/2p5/6N1/3P4/8/PPP2PPP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Karpov Varyantı, Modern Varyant
r1bqkbnr/pp1npppp/2p5/8/3PN3/8/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Karpov Varyantı
r1bqkbnr/pp1p1ppp/2n1p3/1N6/4P3/8/PPP2PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı, Szén Varyantı
r1bqkbnr/pp1p1ppp/2n1p3/2p5/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Franco-Sicilian Varyantı
r1bqkbnr/pp1p1ppp/2n1p3/2p5/4PP2/3P1N2/PPP3PP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, McDonnell Atağı
r1bqkbnr/pp1p1ppp/2n1p3/2p5/4PP2/5N2/PPPP2PP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, McDonnell Atağı
r1bqkbnr/pp1p1ppp/2n1p3/8/3NP3/2N5/PPP2PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı
r1bqkbnr/pp1p1ppp/2n1p3/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı
r1bqkbnr/pp1p1ppp/2n5/2p1p3/4P3/2N2N2/PPPP1PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Anti-Sveshnikov Varyantı
r1bqkbnr/pp1p1ppp/2n5/4p3/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Löwenthal Varyantı
r1bqkbnr/pp1ppp1p/2N3p1/8/4P3/8/PPP2PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha, Değişim Varyantı
r1bqkbnr/pp1ppp1p/2n3p1/1Bp5/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Nyezhmetdinov-Rossolimo Atağı, Fianchetto Varyantı
r1bqkbnr/pp1ppp1p/2n3p1/2p5/4P1P1/2NP4/PPP2P1P/R1BQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Portland Atağı
r1bqkbnr/pp1ppp1p/2n3p1/2p5/4P3/2N3P1/PPPP1P1P/R1BQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
r1bqkbnr/pp1ppp1p/2n3p1/8/2PNP3/8/PP3PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha, Maróczy Bind
r1bqkbnr/pp1ppp1p/2n3p1/8/3NP3/2N5/PPP2PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha, Modern Varyant
r1bqkbnr/pp1ppp1p/2n3p1/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Hızlandırılmış Ejderha
r1bqkbnr/pp1ppp1p/2n3p1/8/4P3/2N2N2/PP3PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Fianchetto Savunması
r1bqkbnr/pp1ppppp/2n5/1Bp5/4P3/5N2/PPPP1PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Nyezhmetdinov-Rossolimo Atağı
r1bqkbnr/pp1ppppp/2n5/2p5/1P2P3/5N2/P1PP1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Portsmouth Gambiti
r1bqkbnr/pp1ppppp/2n5/2p5/2P5/2N3P1/PP1PPP1P/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, İki At, Fianchetto Varyantı
r1bqkbnr/pp1ppppp/2n5/2p5/2P5/2N5/PP1PPPPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, İki At Varyantı
r1bqkbnr/pp1ppppp/2n5/2p5/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Açık
r1bqkbnr/pp1ppppp/2n5/2p5/4P1P1/2N5/PPPP1P1P/R1BQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Grob Atağı
r1bqkbnr/pp1ppppp/2n5/2p5/4P3/2N3P1/PPPP1P1P/R1BQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Fianchetto Varyantı
r1bqkbnr/pp1ppppp/2n5/2p5/4P3/2N5/PPPP1PPP/R1BQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Traditional
r1bqkbnr/pp1ppppp/2n5/2p5/4P3/2N5/PPPPNPPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Chameleon Varyantı
r1bqkbnr/pp1ppppp/2n5/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Old Sicilian
r1bqkbnr/pp1ppppp/2n5/2p5/4PP2/2N5/PPPP2PP/R1BQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Grand Prix Atağı
r1bqkbnr/pp1ppppp/2n5/2p5/8/2NP2P1/PPP1PP1P/R1BQKBNR b KQkq	Mieses Açılışı	Mieses Açılışı, Venezolana Varyantı
r1bqkbnr/pp1ppppp/2n5/8/2BpP3/N7/PPP2PPP/R1BQK1NR b KQkq	Sicilya Savunması	Sicilya Savunması, Kronberger Varyantı, Nemeth Gambiti
r1bqkbnr/pp1ppppp/2n5/8/3N4/2N5/PPP1PPPP/R1BQKB1R b KQkq	Van Geet Açılışı	Van Geet Açılışı, Sicilian İki At
r1bqkbnr/pp1ppppp/2n5/8/3NP3/8/PPP2PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Açık
r1bqkbnr/pp1ppppp/2n5/8/3pP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Açık
r1bqkbnr/pp1ppppp/2n5/8/7Q/2N5/PPP1PPPP/R1B1KBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Novosibirsk Varyantı
r1bqkbnr/pp1ppppp/8/nBp5/1P2P3/5N2/P1PP1PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Nyezhmetdinov-Rossolimo Atağı, San Francisco Gambiti
r1bqkbnr/pp1ppppp/n1p5/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, De Bruycker Savunması
r1bqkbnr/pp1ppppp/n7/2P5/8/8/PPP1PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Benoni Gambiti, Schlenker Savunması
r1bqkbnr/pp1ppppp/n7/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Zukertort Savunması	Zukertort Savunması, Sicilian Knight Varyantı
r1bqkbnr/pp1ppppp/n7/2pP4/8/8/PPP1PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Snail Varyantı
r1bqkbnr/pp2pp1p/2np2p1/8/2B1P3/2N2N2/PP3PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Fianchetto Savunması
r1bqkbnr/pp2ppp1/2np4/2p4p/2P1P3/2N3P1/PP1P1P1P/R1BQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Gloria Varyantı
r1bqkbnr/pp2pppp/2n5/2pp4/3P4/5NP1/PPP1PPBP/RNBQK2R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Ters Grünfeld
r1bqkbnr/pp2pppp/2n5/2pp4/8/5NP1/PPPPPPBP/RNBQK2R w KQkq	Şah Hint Atağı	Şah Hint Atağı, French Varyantı
r1bqkbnr/pp2pppp/2n5/3p4/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Nimzo-American Varyantı
r1bqkbnr/pp2pppp/2n5/3p4/3P4/5N2/PPP2PPP/RNBQKB1R w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Değişim Varyantı
r1bqkbnr/pp2pppp/2n5/8/8/8/PPPP1PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Blackburne Gambiti
r1bqkbnr/pp2pppp/2np4/2p5/4PP2/2PP4/PP4PP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Big Clamp Dizilişi
r1bqkbnr/pp2pppp/2np4/8/4P3/2N5/PPPQ1PPP/R1B1KBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Carlsen Varyantı
r1bqkbnr/pp2pppp/2p2n2/6N1/3P4/8/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Karpov Varyantı, Modern Varyant, Ivanchuk Savunması
r1bqkbnr/pp3ppp/2n1p3/1Bpp4/4PP2/2N2N2/PPPP2PP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
r1bqkbnr/pp3ppp/2n1p3/2pp4/3P4/5NP1/PPP1PPBP/RNBQ1RK1 b kq	Zukertort Açılışı	Zukertort Açılışı, Ters Grünfeld
r1bqkbnr/pp3ppp/2n1p3/2pp4/4PP2/2N2N2/PPPP2PP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
r1bqkbnr/pp3ppp/2n1p3/2ppP3/3P4/2P1B3/PP3PPP/RN1QKBNR b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Kupreichik Varyantı
r1bqkbnr/pp3ppp/2n1p3/2ppP3/3P4/2P2N2/PP3PPP/RNBQKB1R b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Paulsen Atağı
r1bqkbnr/pp3ppp/2n1p3/2ppP3/3P4/2P5/PP3PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı
r1bqkbnr/pp3ppp/2n5/2pp4/3P4/2N2NP1/PP2PP1P/R1BQKB1R b KQkq	Tarrasch Savunması	Tarrasch Savunması, Rubinstein Sistemi
r1bqkbnr/pp3ppp/2n5/2pp4/3P4/5N2/PPPN1PPP/R1BQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Açık Sistemi, Ana Devam Yolu
r1bqkbnr/pp3ppp/2n5/3p4/2pP4/2N2NP1/PP2PP1P/R1BQKB1R w KQkq	Tarrasch Savunması	Tarrasch Savunması, Swedish Varyantı
r1bqkbnr/pp3ppp/2n5/3p4/2pPP3/2N2NP1/PP3P1P/R1BQKB1R b KQkq	Tarrasch Savunması	Tarrasch Savunması, Swedish Varyantı, Central Break
r1bqkbnr/pp3ppp/2n5/4p3/8/3P4/PPP2PPP/RNBQKBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Weber Gambiti
r1bqkbnr/pp3ppp/2np4/1N2p3/4P3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kalashnikov Varyantı
r1bqkbnr/pp3ppp/2npp3/8/2B1P3/2N2N2/PP3PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Scheveningen Dizilişi
r1bqkbnr/ppnppppp/2p5/8/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, De Bruycker Savunması
r1bqkbnr/ppp1pp1p/2n3p1/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Bogoljubow Varyantı, Erben Gambiti
r1bqkbnr/ppp1pppp/2n5/3P4/4p3/2N5/PPP2PPP/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Berlin Gambiti
r1bqkbnr/ppp1pppp/2n5/3p4/2PP4/2N5/PP2PPPP/R1BQKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması
r1bqkbnr/ppp1pppp/2n5/3p4/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması
r1bqkbnr/ppp1pppp/2n5/3p4/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı
r1bqkbnr/ppp1pppp/2n5/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Bogoljubow Varyantı
r1bqkbnr/ppp1pppp/2n5/3p4/3PP3/4B3/PPP2PPP/RN1QKBNR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Hornung Gambiti
r1bqkbnr/ppp1pppp/2n5/3p4/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı
r1bqkbnr/ppp1pppp/2n5/3pP3/3P4/8/PPP2PPP/RNBQKBNR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, İlerleme Varyantı
r1bqkbnr/ppp1pppp/2n5/8/2pP4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması, Janowski Varyantı
r1bqkbnr/ppp1pppp/2n5/8/2pP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması
r1bqkbnr/ppp1pppp/2n5/8/2pPP3/8/PP3PPP/RNBQKBNR w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Central Varyantı, Modern Savunma
r1bqkbnr/ppp1pppp/2n5/8/3Pp3/2N5/PPP2PPP/R1BQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Bogoljubow Varyantı
r1bqkbnr/ppp1pppp/2np4/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Mikenas Varyantı
r1bqkbnr/ppp1pppp/2np4/8/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Williams Varyantı
r1bqkbnr/ppp1pppp/8/3P4/1n1P4/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Aachen Gambiti
r1bqkbnr/ppp1pppp/8/3Pn3/4p3/2N5/PPP2PPP/R1BQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Bogoljubow Varyantı, Nimzowitsch Gambiti
r1bqkbnr/ppp2p1p/2np4/6N1/4PppP/2N5/PPPP2P1/R1BQKB1R w KQkq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Hamppe-Allgaier Gambiti, Alapin Varyantı
r1bqkbnr/ppp2ppp/1n1p4/4p3/2BPP3/5N2/PPP2PPP/RNBQK2R w KQkq	Philidor Savunması	Philidor Savunması, Hanham Varyantı, Sharp Varyantı
r1bqkbnr/ppp2ppp/2n1p3/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Hecht-Reefschläger Varyantı
r1bqkbnr/ppp2ppp/2n1p3/3p4/3PP3/8/PPPN1PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Guimard Savunması
r1bqkbnr/ppp2ppp/2n5/1B1pp3/4P3/2P2N2/PP1P1PPP/RNBQK2R b KQkq	Ponziani Açılışı	Ponziani Açılışı, Spanish Varyantı
r1bqkbnr/ppp2ppp/2n5/1B1pp3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Spanish Karşı Gambiti
r1bqkbnr/ppp2ppp/2n5/3p4/3pP3/2P2N2/PP3PPP/RNBQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, İskoç Gambiti, Reddedilen Göring Gambiti
r1bqkbnr/ppp2ppp/2n5/3pp3/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması, Tartakower Gambiti
r1bqkbnr/ppp2ppp/2n5/3pp3/2PP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması, Lazard Gambiti
r1bqkbnr/ppp2ppp/2n5/3pp3/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Bogoljubow Varyantı, Heinola-Deppe Gambiti
r1bqkbnr/ppp2ppp/2n5/4P3/2Pp4/5N2/PP1NPPPP/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Modern Devam Yolu
r1bqkbnr/ppp2ppp/2n5/4P3/2Pp4/5NP1/PP2PP1P/RNBQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Fianchetto Varyantı
r1bqkbnr/ppp2ppp/2n5/4p3/3PN3/2P5/PP3PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Guimard Savunması, Thunderbunny Varyantı
r1bqkbnr/ppp2ppp/2np4/1B2p3/3PP3/5N2/PPP2PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Steinitz Savunması
r1bqkbnr/ppp2ppp/2np4/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Steinitz Savunması
r1bqkbnr/ppp2ppp/2np4/1B6/3pP3/5N2/PPP2PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Steinitz Savunması, Center Gambiti
r1bqkbnr/ppp2ppp/2np4/4P3/2P5/8/PP2PPPP/RNBQKBNR w KQkq	Rat Savunması	Rat Savunması, English Rat, Lisbon Gambiti
r1bqkbnr/ppp2ppp/2np4/4P3/4P3/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı, de Smet Gambiti
r1bqkbnr/ppp2ppp/2np4/4P3/8/2N5/PPPPP1PP/R1BQKBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Hergert Gambiti
r1bqkbnr/ppp2ppp/2np4/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Paris Savunması
r1bqkbnr/ppp2ppp/2p5/8/8/8/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, The Walrus
r1bqkbnr/ppp2ppp/3p4/8/3QP3/3B4/PPP2PPP/RNB1K2R b KQkq	İskoç Açılışı	İskoç Açılışı, Ghulam-Kassim Varyantı
r1bqkbnr/ppp3pp/2n2p2/3pp3/Q3P3/2P2N2/PP1P1PPP/RNB1KB1R w KQkq	Ponziani Açılışı	Ponziani Açılışı, Steinitz Varyantı
r1bqkbnr/ppp3pp/2n2p2/4P3/2Pp4/5N2/PP1NPPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Janowski Varyantı
r1bqkbnr/ppp3pp/2n5/4Pp2/3pN3/6P1/PPP1PP1P/R1BQKBNR w KQkq	Macar Açılışı	Macar Açılışı, Asten Gambiti
r1bqkbnr/ppp3pp/2np4/3Ppp2/4P3/2P2N2/PP3PPP/RNBQKB1R b KQkq	Ponziani Açılışı	Ponziani Açılışı, Ponziani Karşı Gambiti, Schmidt Atağı
r1bqkbnr/pppn1ppp/3p4/4p3/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Philidor Savunması	Philidor Savunması, Hanham Varyantı
r1bqkbnr/pppn1ppp/4p3/8/3PN3/8/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Rubinstein Varyantı, Blackburne Savunması
r1bqkbnr/pppnpppp/3p4/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Rat Savunması	Rat Savunması, Antal Savunması
r1bqkbnr/pppnpppp/8/8/2pP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Godes Varyantı
r1bqkbnr/pppp1p1p/2n3p1/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Fianchetto Savunması
r1bqkbnr/pppp1p1p/2n3p1/3N4/3pP3/5N2/PPP2PPP/R1BQKB1R b KQkq	Üç At Açılışı	Üç At Açılışı, Steinitz-Rosenthal Varyantı
r1bqkbnr/pppp1p1p/2n3p1/4p3/4P3/2N2N2/PPPP1PPP/R1BQKB1R w KQkq	Üç At Açılışı	Üç At Açılışı, Steinitz Savunması
r1bqkbnr/pppp1p1p/2n5/1B2p1p1/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Brentano Gambiti
r1bqkbnr/pppp1p1p/2n5/4N3/4PppP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Neumann Savunması
r1bqkbnr/pppp1p1p/2n5/4p1p1/4PP2/5N2/PPPP2PP/RNBQKB1R w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Zilbermints Double Gambiti
r1bqkbnr/pppp1p1p/2n5/6N1/4PppP/2N5/PPPP2P1/R1BQKB1R b KQkq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Hamppe-Allgaier Gambiti
r1bqkbnr/pppp1p1p/2n5/6p1/2B1Pp2/5N2/PPPP2PP/RNBQK2R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Blachly Gambiti
r1bqkbnr/pppp1p1p/2n5/6p1/3PPp2/2N2N2/PPP3PP/R1BQKB1R b KQkq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Pierce Gambiti
r1bqkbnr/pppp1p1p/2n5/8/2B1Pp2/2N2p2/PPPP2PP/R1BQ1RK1 w kq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Hamppe-Muzio Gambiti
r1bqkbnr/pppp1p1p/2n5/8/2B1Pp2/5Q2/PPPP2PP/RNB2RK1 w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Muzio Gambiti, Holloway Savunması
r1bqkbnr/pppp1p1p/2n5/8/2B1Ppp1/2N2N2/PPPP2PP/R1BQ1RK1 b kq	Viyana Açılışı	Viyana Açılışı, Hamppe-Muzio Gambiti
r1bqkbnr/pppp1p2/2n4p/4p1P1/4P3/5N2/PPPP2PP/RNBQKB1R w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Hobbs-Zilbermints Gambiti
r1bqkbnr/pppp1pp1/2n4p/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Anti-Fried Liver Savunması
r1bqkbnr/pppp1ppp/2n1p3/8/4P3/2N5/PPPP1PPP/R1BQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, French Connection
r1bqkbnr/pppp1ppp/2n1p3/8/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Franco-Nimzowitsch Varyantı
r1bqkbnr/pppp1ppp/2n5/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı
r1bqkbnr/pppp1ppp/2n5/1B6/3pP3/5N2/PPP2PPP/RNBQK2R b KQkq	İskoç Açılışı	İskoç Açılışı, Relfsson Gambiti
r1bqkbnr/pppp1ppp/2n5/3Pp3/4P3/8/PPP2PPP/RNBQKBNR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı, Linksspringer Varyantı
r1bqkbnr/pppp1ppp/2n5/4N3/4P3/8/PPPP1PPP/RNBQKB1R b KQkq	Irish Gambiti	Irish Gambiti
r1bqkbnr/pppp1ppp/2n5/4P3/8/8/PPPPP1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, Schlechter Gambiti
r1bqkbnr/pppp1ppp/2n5/4p3/1P2P3/5N2/P1PP1PPP/RNBQKB1R b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Pachman Wing Gambiti
r1bqkbnr/pppp1ppp/2n5/4p3/2B1P3/2P2N2/P2P1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Mayet Savunması
r1bqkbnr/pppp1ppp/2n5/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı
r1bqkbnr/pppp1ppp/2n5/4p3/2P1P3/5N2/PP1P1PPP/RNBQKB1R b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Dresden Açılışı
r1bqkbnr/pppp1ppp/2n5/4p3/2P5/2N2N2/PP1PPPPP/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Üç At Sistemi
r1bqkbnr/pppp1ppp/2n5/4p3/2P5/2N5/PP1PPPPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Ters Kapalı Sicilian
r1bqkbnr/pppp1ppp/2n5/4p3/3P4/2N2N2/PPP1PPPP/R1BQKB1R b KQkq	Van Geet Açılışı	Van Geet Açılışı, Napoleon Atağı
r1bqkbnr/pppp1ppp/2n5/4p3/3PP3/2N5/PPP2PPP/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Fyfe Gambiti
r1bqkbnr/pppp1ppp/2n5/4p3/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı
r1bqkbnr/pppp1ppp/2n5/4p3/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı
r1bqkbnr/pppp1ppp/2n5/4p3/4P3/2N2N2/PPPP1PPP/R1BQKB1R b KQkq	Üç At Açılışı	Üç At Açılışı
r1bqkbnr/pppp1ppp/2n5/4p3/4P3/2N3P1/PPPP1P1P/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Paulsen Varyantı
r1bqkbnr/pppp1ppp/2n5/4p3/4P3/2N5/PPPP1PPP/R1BQKBNR w KQkq	Viyana Açılışı	Viyana Açılışı, Max Lange Savunması
r1bqkbnr/pppp1ppp/2n5/4p3/4P3/2P2N2/PP1P1PPP/RNBQKB1R b KQkq	Ponziani Açılışı	Ponziani Açılışı
r1bqkbnr/pppp1ppp/2n5/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Şah Atı Açılışı	Şah Atı Açılışı, Normal Varyant
r1bqkbnr/pppp1ppp/2n5/4p3/4P3/5N2/PPPPBPPP/RNBQK2R b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Tayler Açılışı
r1bqkbnr/pppp1ppp/2n5/4p3/4P3/5NP1/PPPP1P1P/RNBQKB1R b KQkq	Şah Atı Açılışı	Şah Atı Açılışı, Konstantinopolsky
r1bqkbnr/pppp1ppp/2n5/4p3/4PP2/2N5/PPPP2PP/R1BQKBNR b KQkq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile
r1bqkbnr/pppp1ppp/2n5/4p3/4PP2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Queen Knight Savunması
r1bqkbnr/pppp1ppp/2n5/4p3/5P2/1P6/PBPPP1PP/RN1QKBNR b KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Pachman Gambiti
r1bqkbnr/pppp1ppp/2n5/4p3/6P1/7P/PPPPPP2/RNBQKBNR w KQkq	Grob Açılışı	Grob Açılışı, London Savunması
r1bqkbnr/pppp1ppp/2n5/4p3/8/1P2P3/PBPP1PPP/RN1QKBNR b KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Modern Varyant
r1bqkbnr/pppp1ppp/2n5/4p3/8/1P6/PBPPPPPP/RN1QKBNR w KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Modern Varyant
r1bqkbnr/pppp1ppp/2n5/8/2B1P3/2p2N2/PP3PPP/RNBQK2R b KQkq	İskoç Açılışı	İskoç Açılışı, Göring Gambiti, Double Pawn Sacrifice
r1bqkbnr/pppp1ppp/2n5/8/2B1Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Maurian Savunması
r1bqkbnr/pppp1ppp/2n5/8/2BpP3/5N2/PPP2PPP/RNBQK2R b KQkq	İskoç Açılışı	İskoç Açılışı, İskoç Gambiti
r1bqkbnr/pppp1ppp/2n5/8/2Q1P3/8/PPP2PPP/RNB1KBNR b KQkq	Merkez Açılışı	Merkez Açılışı, Hall Varyantı
r1bqkbnr/pppp1ppp/2n5/8/3NP3/8/PPP2PPP/RNBQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı
r1bqkbnr/pppp1ppp/2n5/8/3PPp2/2N5/PPP3PP/R1BQKBNR b KQkq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Steinitz Gambiti
r1bqkbnr/pppp1ppp/2n5/8/3QP3/8/PPP2PPP/RNB1KBNR w KQkq	Merkez Açılışı	Merkez Açılışı, Normal Varyant
r1bqkbnr/pppp1ppp/2n5/8/3pP3/2P2N2/PP3PPP/RNBQKB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Göring Gambiti
r1bqkbnr/pppp1ppp/2n5/8/3pP3/5N2/PPP2PPP/RNBQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı
r1bqkbnr/pppp1ppp/2n5/8/4P3/4Q3/PPP2PPP/RNB1KBNR b KQkq	Merkez Açılışı	Merkez Açılışı, Paulsen Atağı Varyantı
r1bqkbnr/pppp1ppp/2n5/8/4PP2/8/PPP3PP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı, Riemann Savunması
r1bqkbnr/pppp1ppp/2n5/8/4Pp2/2N2N2/PPPP2PP/R1BQKB1R b KQkq	Viyana Gambiti	Viyana Gambiti, Max Lange Savunması ile, Knight Varyantı
r1bqkbnr/pppp1ppp/2n5/8/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, MacLeod Savunması
r1bqkbnr/pppp1ppp/2n5/8/5p2/2N1PN2/PPPP2PP/R1BQKB1R b KQkq	Van't Kruijs Açılışı	Van't Kruijs Açılışı, Keoni-Hiva Gambiti, Alua Varyantı
r1bqkbnr/pppp1ppp/2n5/8/Q7/2N5/PPP1PPPP/R1B1KBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Ters Scandinavian
r1bqkbnr/pppp1ppp/6n1/8/4PP2/8/PPP3PP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı, Ana Devam Yolu
r1bqkbnr/pppp1ppp/8/1B2p3/3nP3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Bird Varyantı
r1bqkbnr/pppp1ppp/8/3Pp3/2Pn4/8/PP2PPPP/RNBQKBNR w KQkq	Mikenas Savunması	Mikenas Savunması, Cannstatter Varyantı
r1bqkbnr/pppp1ppp/8/4n3/3PP3/8/PPP2PPP/RNBQKB1R b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Schulze-Müller Gambiti
r1bqkbnr/pppp1ppp/8/4n3/4P3/2N5/PPP2PPP/R1BQKBNR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı, Keres Atağı
r1bqkbnr/pppp1ppp/8/4n3/4P3/5N2/PPP2PPP/RNBQKB1R b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı, Paulsen Atağı
r1bqkbnr/pppp1ppp/8/4p3/2BnP3/5N2/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Blackburne-Kostić Gambiti
r1bqkbnr/pppp1ppp/8/4p3/3nP3/5N2/PPP2PPP/RNBQKB1R w KQkq	İskoç Açılışı	İskoç Açılışı, Lolli Varyantı
r1bqkbnr/pppp1ppp/8/8/2BpP3/8/PPP2PPP/RNBQK2R b KQkq	İskoç Açılışı	İskoç Açılışı, Napoleon Gambiti
r1bqkbnr/pppp1ppp/8/8/2n5/2N5/PP2PPPP/R1BQKBNR w KQkq	Mikenas Savunması	Mikenas Savunması, Pozarek Gambiti
r1bqkbnr/pppp1ppp/8/8/3QP3/8/PPP2PPP/RNB1KB1R b KQkq	İskoç Açılışı	İskoç Açılışı, Lolli Varyantı
r1bqkbnr/pppp1ppp/8/nB2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Pollock Savunması
r1bqkbnr/pppp2pp/2B5/4pp2/4P3/5N2/PPPP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Schliemann Savunması, Değişim Varyantı
r1bqkbnr/pppp2pp/2n2p2/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Nürnberg Varyantı
r1bqkbnr/pppp2pp/2n2p2/4P3/4P3/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kennedy Varyantı, Hammer Gambiti
r1bqkbnr/pppp2pp/2n2p2/4P3/4P3/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Soller-Zilbermints Gambiti
r1bqkbnr/pppp2pp/2n2p2/4P3/8/5N2/PPP1PPPP/RNBQKB1R w KQkq	Englund Gambiti	Englund Gambiti, Soller Gambiti Deferred
r1bqkbnr/pppp2pp/2n5/1B2pP2/8/5N2/PPPP1PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Schliemann Savunması, Kabul Edilen Jaenisch Gambiti
r1bqkbnr/pppp2pp/2n5/1B2pp2/3PP3/5N2/PPP2PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Schliemann Savunması, Schönemann Atağı
r1bqkbnr/pppp2pp/2n5/1B2pp2/4P3/2N2N2/PPPP1PPP/R1BQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Schliemann Savunması, Dyckhoff Varyantı
r1bqkbnr/pppp2pp/2n5/1B2pp2/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Schliemann Savunması
r1bqkbnr/pppp2pp/2n5/4Np2/4P3/8/PPPP1PPP/RNBQKB1R w KQkq	Leton Gambiti	Leton Gambiti, Fraser Savunması
r1bqkbnr/pppp2pp/2n5/4pP2/8/3P1N2/PPP2PPP/RNBQKB1R b KQkq	Leton Gambiti	Leton Gambiti, Clam Gambiti
r1bqkbnr/pppp2pp/2n5/4pp2/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İtalyan Açılışı	İtalyan Açılışı, Rousseau Gambiti
r1bqkbnr/pppp2pp/2n5/4pp2/2N1P3/8/PPPP1PPP/R1BQKBNR w KQkq	Sodium Atağı	Sodium Atağı, Durkin Gambiti
r1bqkbnr/pppp2pp/2n5/4pp2/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Viyana Açılışı	Viyana Açılışı, Philidor Karşı Gambiti
r1bqkbnr/pppp2pp/2n5/4pp2/4P3/2N2N2/PPPP1PPP/R1BQKB1R w KQkq	Üç At Açılışı	Üç At Açılışı, Winawer Savunması
r1bqkbnr/pppp2pp/2n5/4pp2/4P3/2P2N2/PP1P1PPP/RNBQKB1R w KQkq	Ponziani Açılışı	Ponziani Açılışı, Ponziani Karşı Gambiti
r1bqkbnr/pppp2pp/2n5/4pp2/4PP2/5N2/PPPP2PP/RNBQKB1R w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Miles Savunması
r1bqkbnr/pppp2pp/2n5/5p2/4P3/4Q3/PPP2PPP/RNB1KBNR w KQkq	Merkez Açılışı	Merkez Açılışı, l'Hermet Varyantı
r1bqkbnr/pppp3p/2n3p1/1B2pp2/4P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Fianchetto Savunması, Kevitz Gambiti
r1bqkbnr/ppppnppp/8/3Pp3/2P5/8/PP2PPPP/RNBQKBNR w KQkq	Mikenas Savunması	Mikenas Savunması, Lithuanian Varyantı
r1bqkbnr/ppppp1pp/2n2p2/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Neo-Mongoloid Savunması
r1bqkbnr/ppppp1pp/2n5/5P2/8/5N2/PPPP1PPP/RNBQKB1R b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Kabul Edilen Colorado Karşı Gambiti
r1bqkbnr/ppppp1pp/2n5/5p2/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Colorado Karşı Gambiti
r1bqkbnr/pppppp1p/2n3p1/8/4P3/2N5/PPPP1PPP/R1BQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Pirc Connection
r1bqkbnr/pppppppp/2n5/1B6/4P3/8/PPPP1PPP/RNBQK1NR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Pseudo-Spanish Varyantı
r1bqkbnr/pppppppp/2n5/8/1P2P3/8/P1PP1PPP/RNBQKBNR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Wheeler Gambiti
r1bqkbnr/pppppppp/2n5/8/1P6/8/P1PPPPPP/RNBQKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Grigorian Varyantı
r1bqkbnr/pppppppp/2n5/8/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Lithuanian Varyantı
r1bqkbnr/pppppppp/2n5/8/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Mikenas Savunması	Mikenas Savunması
r1bqkbnr/pppppppp/2n5/8/3PP3/8/PPP2PPP/RNBQKBNR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması
r1bqkbnr/pppppppp/2n5/8/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, (ret) Varyantı
r1bqkbnr/pppppppp/2n5/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması
r1bqkbnr/pppppppp/2n5/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Black Mustang Savunması
r1bqkbnr/pppppppp/n7/8/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Avustralya Savunması	Avustralya Savunması
r1bqkbnr/pppppppp/n7/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Lemming Savunması	Lemming Savunması
r1bqkn1r/pp2bppp/2p2n2/3p2B1/3P4/2NBPN2/PPQ2PPP/R3K2R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
r1bqnrk1/p2p1ppp/1pn1p3/2p5/2PPP3/P1PB4/4NPPP/R1BQK2R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı, Capablanca Varyantı
r1bqr1k1/1p1n1pbp/p2p1np1/2pP4/P7/2N3P1/1P1NPPBP/R1BQ1RK1 w -	Benoni Savunması	Benoni Savunması, Fianchetto Varyantı, Hastings Savunması, Ana Devam Yolu
r1bqr1k1/1pp2pbp/3p1np1/p1n5/2PNP3/2N3PP/PP3PB1/R1BQR1K1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Long Varyantı
r1bqr1k1/1ppnbppp/p4n2/3p2B1/3P4/2NBPN2/PPQ2PPP/R3K2R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ortodoks Savunması, Rubinstein Varyantı
r1bqr1k1/2p1bppp/p1np1n2/1p2p3/4P3/1BP2N1P/PP1P1PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Zaitsev Sistemi
r1bqr1k1/pp1n1pbp/3p1np1/2pP4/4P3/2N5/PP1NBPPP/R1BQ1RK1 w -	Benoni Savunması	Benoni Savunması, Klasik Varyant, Czerniak Savunması, Tal Devam Yolu
r1bqr1k1/pp1n1pbp/3p1np1/2pP4/4PP2/2N2N2/PP2B1PP/R1BQ1RK1 w -	Benoni Savunması	Benoni Savunması, Dört Piyon Atağı, Ana Devam Yolu
r1bqr1k1/pp1n1pbp/3p1np1/2pP4/4PP2/2N5/PP1NB1PP/R1BQ1RK1 b -	Benoni Savunması	Benoni Savunması, Dört Piyon Atağı, Ana Devam Yolu
r1bqr1k1/pp1n1ppp/2pbpn2/3p4/2PP4/1PNBPN2/PBQ2PPP/R3K2R b KQ	Semi-Slav Savunması	Semi-Slav Savunması, Chigorin Savunması
r1bqr1k1/pp1nbpp1/2p2n1p/3p4/3P3B/2NBP3/PPQ1NPPP/R4RK1 b -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
r1bqr1k1/pp1nbppp/2p2n2/3p2B1/3P4/2NBP3/PPQ1NPPP/R4RK1 b -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
r1bqr1k1/pp2bpp1/2n2n1p/3p4/3N4/2N1B1P1/PP2PPBP/R2Q1RK1 w -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, Ana Devam Yolu
r1bqr1k1/pp2bppp/2n2n2/3p2B1/3N4/2N3P1/PP2PPBP/R2Q1RK1 w -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, Petursson Varyantı
r1bqr1k1/pp3pbp/n2p1np1/2pP4/4P3/2N2P2/PP1NB1PP/R1BQ1RK1 b -	Benoni Savunması	Benoni Savunması, Klasik Varyant, Czerniak Savunması
r1bqr1k1/pp3pbp/n2p1np1/2pP4/4P3/2N5/PP1NBPPP/R1BQ1RK1 w -	Benoni Savunması	Benoni Savunması, Klasik Varyant, Czerniak Savunması
r1bqr1k1/ppp2ppp/2np1n2/8/1bB1P3/2N1Q2N/PPPB1PPP/2KR3R b -	Merkez Açılışı	Merkez Açılışı, Kupreichik Varyantı
r1bqr1k1/pppp1ppp/2n2n2/3NpQ2/1bP5/4PN2/PP1P1PPP/R1B1KB1R b KQ	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Quiet Devam Yolu
r1bqr1k1/pppp1ppp/2n2n2/8/1bPNp3/2N3P1/PP1PPPBP/R1BQ1RK1 w -	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Dört At Varyantı, Fianchetto Devam Yolu, Gecikmiş .. Nc6
r1bqrnk1/pp2bppp/2p2n2/3p2B1/3P4/2NBP3/PPQ1NPPP/R4RK1 w -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
r1bqrnk1/ppp1bppp/5n2/3p2B1/3P4/2NBP3/PPQ1NPPP/2KR3R b -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Chameleon Varyantı
r1q2rk1/pp2ppbp/2npbnp1/8/4PP2/1NN1B3/PPP1B1PP/R2Q1RK1 w -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Tartakower Devam Yolu
r1r3k1/pp1bppb1/2np1np1/q6p/3NP2P/1BN1BP2/PPPQ2P1/2KR3R w -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Soltis Varyantı
r1r3k1/pp1bppbp/2np1np1/q7/3NP2P/1BN1BP2/PPPQ2P1/2KR3R b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı
r2k1b1r/pppb1ppp/2p5/4Pn2/8/2N2N2/PPP2PPP/R1B2RK1 w -	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Berlin Wall
r2n1rk1/ppp1qppp/3p1n2/1B2p1B1/3PP1b1/2P2N2/P1P2PPP/R2QR1K1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Simetrik Varyant
r2q1bnr/ppp1kBpp/3p4/3NN3/4P3/8/PP3PPP/R1Bb1RK1 b -	İskoç Açılışı	İskoç Açılışı, Sea-Cadet Mate
r2q1knr/pppb1Bpp/1b1p4/n7/3PP3/2N2N2/P1Q2PPP/R1B2RK1 b -	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Fraser-Mortimer Atağı
r2q1rk1/1b1nbppp/p2p1n2/1pp1p3/3PP3/2P2N1P/PPBN1PP1/R1BQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Breyer Savunması
r2q1rk1/1bp1bppp/p1n5/1p1np3/P7/1BP2N2/1P1P1PPP/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Marshall Atağı
r2q1rk1/1bp1bppp/p1np1n2/1p2p3/4P3/1BP2N1P/PP1P1PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Flohr Sistemi
r2q1rk1/2p1bppp/p1n1b3/1p1pP3/4n3/1BP2N2/PP1NQPPP/R1B2RK1 b -	İspanyol Açılışı	İspanyol Açılışı, Açık, Malkin Varyantı
r2q1rk1/2p1bppp/p1np1n2/1p2p3/3PP1b1/1BP2N2/PP3PPP/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Bogoljubow Varyantı
r2q1rk1/2p1bppp/p1np1n2/1p2p3/P2PP1b1/1BP2N2/1P3PPP/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Yates Varyantı, Short Atağı
r2q1rk1/2p1bppp/p1npbn2/1p2p3/4P3/1BP2N1P/PP1P1PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Kholmov Varyantı
r2q1rk1/2p1bppp/p3b3/1p1pn3/3Nn3/1BP5/PP3PPP/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Açık, Breslau Varyantı
r2q1rk1/2p2ppp/p1n1b3/1pbpP3/8/2P2N2/PPBN1nPP/R1BQ1RK1 w -	İspanyol Açılışı	İspanyol Açılışı, Açık, Dilworth Varyantı
r2q1rk1/3nbppp/bpp1pn2/p2p4/2PP4/1P3NP1/PBQNPPBP/R4RK1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı, Sokolsky Varyantı
r2q1rk1/p2nbppp/bpp1pn2/3p4/2PP1B2/5NP1/PPQNPPBP/R4RK1 w -	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
r2q1rk1/p3bppp/1pn1bn2/2pp2B1/3P4/2N2NP1/PP2PPBP/2RQ1RK1 w -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tarrasch Savunması, Stoltz Varyantı
r2q1rk1/pb1n1ppp/2pbpn2/1p6/3P4/P1NBPN2/1PQ2PPP/R1B2RK1 b -	Semi-Slav Savunması	Semi-Slav Savunması, Chigorin Savunması
r2q1rk1/pb1nbppp/1pp1p3/8/2PPQB2/5NP1/PP3PBP/R4RK1 b -	Catalan Açılışı	Catalan Açılışı, Kapalı, Ana Devam Yolu
r2q1rk1/pb1nbppp/1pp1pn2/3p4/2PP4/1PNBPN2/PBQ2PPP/R4RK1 b -	Semi-Slav Savunması	Semi-Slav Savunması, Ana Devam Yolu
r2q1rk1/pb1nbppp/1pp1pn2/3p4/2PPP3/5NP1/PPQN1PBP/R1B2RK1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı, Ana Devam Yolu
r2q1rk1/pb1nbppp/1pp1pn2/3p4/2PPPB2/5NP1/PPQN1PBP/R4RK1 b -	Catalan Açılışı	Catalan Açılışı, Kapalı
r2q1rk1/pb1nbppp/2p1pn2/1p1p4/2PP4/1PN2NP1/P1Q1PPBP/R1BR2K1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı, Spassky Gambiti
r2q1rk1/pb2bppp/npp1pn2/3p4/2PPP3/5NP1/PPQN1PBP/R1B2RK1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı
r2q1rk1/pbpn1ppp/1p1bpn2/3p4/2PP4/1P1BPN2/PB1N1PPP/R2Q1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
r2q1rk1/pbppbppp/np2pn2/8/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Vezir Hint Savunması	Vezir Hint Savunması, Klasik Varyant, Tiviakov Savunması
r2q1rk1/pp1bbppp/2nppn2/8/4PP2/1NN1B3/PPP1B1PP/R2Q1RK1 b -	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Modern Varyant
r2q1rk1/pp1bppbp/2np1np1/8/2BNP3/2N1BP2/PPPQ2PP/2KR3R b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı
r2q1rk1/pp1bppbp/2np1np1/8/2BNP3/2N1BP2/PPPQ2PP/R3K2R w KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Ana Devam Yolu
r2q1rk1/pp1bppbp/2np1np1/8/3NP3/1BN1BP2/PPPQ2PP/R3K2R b KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Ana Devam Yolu
r2q1rk1/pp2bpp1/2n2n1p/3p4/3N2b1/2N1B1P1/PP2PPBP/R2Q1RK1 w -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, Spassky Varyantı
r2q1rk1/pp2bppp/2n1bn2/2pp2B1/3P4/2N2NP1/PP2PPBP/R2Q1RK1 w -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, Endgame Varyantı
r2q1rk1/pp2bppp/2n1bn2/3p2B1/2pP4/2N2NP1/PP2PPBP/2RQ1RK1 w -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, Bogoljubow Varyantı
r2q1rk1/pp2bppp/2npbn2/2p3B1/4P3/2N2N2/PPP1BPPP/R2QR1K1 b -	Philidor Savunması	Philidor Savunması, Berger Varyantı
r2q1rk1/pp2pBbp/6p1/n1p5/3PP1b1/2P1BP2/P3N1PP/R2Q1RK1 b -	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Seville Varyantı
r2q1rk1/pp2ppbp/1nnp2p1/5b2/2PP1B2/2N2N1P/PP2BPP1/R2Q1RK1 b -	Alekhine Savunması	Alekhine Savunması, Değişim Varyantı, Karpov Varyantı
r2q1rk1/pp2ppbp/3p1np1/n4P2/2b1P3/1NNBB3/PPP3PP/R2Q1RK1 b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Spielmann Varyantı
r2q1rk1/pp2ppbp/3pbnp1/8/2BBP3/2N2P2/PPPQ2PP/R3K2R w KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Czerniak Varyantı
r2q1rk1/pp2ppbp/3pbnp1/n7/4PP2/1NN1B3/PPP1B1PP/R2Q1RK1 w -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Maróczy Devam Yolu
r2q1rk1/pp2ppbp/4b1p1/n2P4/4P3/3BBP2/P3N1PP/R2Q1RK1 b -	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Sokolsky Varyantı
r2q1rk1/pp2ppbp/4b1p1/n7/3PP3/3BBP2/P3N1PP/R2Q1RK1 w -	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Spassky Varyantı
r2q1rk1/pp2ppbp/5np1/n2p1P2/4P3/1NNPB3/PP4PP/R2Q1RK1 w -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Bernard Savunması
r2q1rk1/ppp1ppbp/1nn3p1/8/3PP1b1/2NQBN2/PP2BPPP/2KR3R b -	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Keres Varyantı
r2q1rk1/ppp1ppbp/2np1np1/5b2/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Lesser Simagin (Spassky)
r2q1rk1/ppp1ppbp/2np1np1/8/2PP2b1/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Simagin Varyantı
r2q1rk1/ppp2ppp/2npbn2/1B2p1B1/1b2P3/2NP1N2/PPP2PPP/R2Q1RK1 w -	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Simetrik Varyant, Tarrasch Varyantı
r2q1rk1/pppbbppp/2np1n2/1B2p3/3PP3/2N2N2/PPP2PPP/R1BQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Tarrasch Tuzağı
r2q2nr/pppb1kpp/1b1p4/n7/3PP3/2N2N2/P1Q2PPP/R1B2RK1 w -	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Mortimer-Evans Gambiti
r2qbrk1/1pp1bppp/p1np1n2/4p3/B2PP3/2P2N2/PP1N1PPP/R1BQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Kecskemet Varyantı
r2qk1nr/ppp2pbp/2npb1p1/4p3/2P5/2N1P1P1/PP1PNPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Bremen-Hort Varyantı
r2qk1nr/ppp2ppp/1bnp4/8/2BPP1b1/2N2N2/P4PPP/R1BQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti
r2qk1nr/ppp2ppp/1bnp4/8/Q1BPP1b1/2N2N2/P4PPP/R1B2RK1 b kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Fraser Atağı
r2qk1nr/ppp2ppp/2np4/2b5/2BpP1b1/2P2N2/PP3PPP/RNBQ1RK1 w kq	İskoç Açılışı	İskoç Açılışı, İskoç Gambiti, Cochrane-Anderssen Varyantı
r2qk1nr/ppp2ppp/2np4/b3p3/2BPP1b1/2P2N2/P4PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Alapin-Steinitz Varyantı
r2qk1nr/pppb1ppp/2np4/b3p3/2BPP3/2P2N2/P4PPP/RNBQ1RK1 w kq	İtalyan Açılışı	İtalyan Açılışı, Evans Gambiti, Sanders-Alapin Varyantı
r2qk2r/1b1n1ppp/p2bpn2/1pp5/3P4/1BN1PN2/PP2QPPP/R1BR2K1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Alekhine Sistemi, Smyslov Varyantı
r2qk2r/1b1nbppp/pp1ppn2/8/2PQ4/1PN2NP1/P3PPBP/R1BR2K1 w kq	İngiliz Açılışı	İngiliz Açılışı, Simetrik, Hedgehog, Flexible Dizilişi
r2qk2r/1bppbppp/p1n2n2/1p2p3/4P3/1B3N2/PPPP1PPP/RNBQR1K1 w kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Trajkovic Counterattack
r2qk2r/1p1bbppp/p1nppn2/6B1/3NPP2/2N5/PPPQ2PP/2KR1B1R w kq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Neo-Modern Varyant
r2qk2r/2p1bppp/p1n1b3/1p1pP3/2P1n3/1B3N2/PP2QPPP/RNB2RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Howell Atağı
r2qk2r/2p1bppp/p1n1b3/1p1pP3/4n3/1BP2N2/PP3PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Klasik Savunma
r2qk2r/2p1bppp/p1n1b3/1p1pP3/4n3/1BP2N2/PP3PPP/RNBQR1K1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Klasik Savunma, Ana Devam Yolu
r2qk2r/2p1bppp/p1n1b3/1pnpP3/8/1BP2N2/PP1N1PPP/R1BQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Klasik Savunma
r2qk2r/2p1bppp/p1np1n2/1p2p3/3PP1b1/1BP2N2/PP2QPPP/RNB1K2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Wormald Atağı, Grünfeld Varyantı
r2qk2r/2p1nppp/p3b3/1pbpP3/4n3/1BPQ1N2/PP3PPP/RNB2RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Motzko Atağı, Nenarokov Varyantı
r2qk2r/2p2ppp/p1n1b3/1pbpP3/4n3/1B3N2/PPPN1PPP/R1B1QRK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Bernstein Varyantı, Luther Devam Yolu
r2qk2r/2p2ppp/p1n1b3/1pbpP3/4n3/1BP2N2/PP1N1PPP/R1BQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, St. Petersburg Varyantı
r2qk2r/2p2ppp/p1n1b3/1pbpP3/4n3/1BP2N2/PP3PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Italian Varyantı
r2qk2r/2p2ppp/p1n1b3/1pbpP3/4n3/1BPQ1N2/PP3PPP/RNB2RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Motzko Atağı
r2qk2r/3bbppp/p1nppB2/1p6/4PP2/2N2N2/PPPQ2PP/2KR1B1R b kq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Neo-Modern Varyant, Nyezhmetdinov Atağı
r2qk2r/pp1n1pp1/2pbpn1p/7P/3P4/3Q1NN1/PPPB1PP1/2KR3R w kq	Caro-Kann Savunması	Caro-Kann Savunması, Klasik Varyant, Seirawan Varyantı
r2qk2r/pp1n1ppp/2pb1n2/3p4/3P2b1/2N2NP1/PP2PPBP/R1BQ1RK1 w kq	Şah Hint Atağı	Şah Hint Atağı, Keres Varyantı
r2qk2r/pp1nbpp1/2p1pn1p/7P/3P4/3Q1NN1/PPPB1PP1/2KR3R w kq	Caro-Kann Savunması	Caro-Kann Savunması, Klasik Varyant, Lobron Sistemi
r2qk2r/pp3ppp/2n1pn2/3p1b2/1b1P1B2/1QN1PN2/PP3PPP/R3KB1R w KQkq	Slav Savunması	Slav Savunması, Değişim Varyantı, Trifunovic Varyantı
r2qk2r/ppp1b1pp/2n5/3p1p2/2PPn1b1/3B1N2/PP3PPP/RNBQR1K1 b kq	Petrov Savunması	Petrov Savunması, Klasik Atak, Krause Varyantı
r2qk2r/ppp1b1pp/2n5/3p1p2/3Pn1b1/2PB1N2/PP1N1PPP/R1BQR1K1 b kq	Petrov Savunması	Petrov Savunması, Klasik Atak, Berger Varyantı
r2qk2r/ppp2p1p/2n1bPp1/2b3N1/2pp4/8/PPP2PPP/RNBQR1K1 w kq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Max Lange Atağı, Loman Savunması
r2qk2r/ppp2pPp/2n1b3/2b5/2pp4/5N2/PPP2PPP/RNBQR1K1 b kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Max Lange Atağı (kabul)
r2qk2r/ppp2ppp/2np1n2/2b5/2B1Pp2/2NP1Q1P/PPP3P1/R1B1K2R w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik, Svenonius Varyantı
r2qk2r/ppp2ppp/2np1n2/4p3/1bP1P1b1/2N3P1/PP1PNPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Ters Kapalı Sicilian
r2qk2r/ppp3pp/2n5/3p1p2/2PPn1bb/3B1N2/PP3PPP/RNBQR1K1 w kq	Petrov Savunması	Petrov Savunması, Klasik Atak, Maróczy Varyantı
r2qk2r/pppbbppp/2Bp1n2/4p3/3PP3/2N2N2/PPP2PPP/R1BQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Kapalı Showalter Varyantı
r2qk2r/pppbbppp/2np1n2/1B2p1B1/3PP3/2N2N2/PPP2PPP/R2Q1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Kapalı Bernstein Varyantı
r2qk2r/pppbbppp/2np1n2/1B2p3/3PP3/2N2N2/PPP2PPP/R1BQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Hedgehog Varyantı
r2qkb1r/1b1n1ppp/p3pn2/1pp5/3P4/2NBPN2/PP2QPPP/R1B2RK1 w kq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı
r2qkb1r/1bpp1ppp/p1n2n2/1p2p3/4P3/1B3N2/PPPP1PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Arkhangelsk Varyantı
r2qkb1r/1p1b1ppp/p1nppn2/6B1/3NP3/2N5/PPPQ1PPP/2KR1B1R w kq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Neo-Modern Varyant
r2qkb1r/1p2pppp/p2p1n2/2p3B1/3Pb3/2P2N2/PP3PPP/RN1QR1K1 b kq	Sicilya Savunması	Sicilya Savunması, Moscow Varyantı, Moscow Gambiti
r2qkb1r/1p3ppp/p1npbn2/4p1B1/4P3/N1N5/PPP2PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Pelikan Varyantı, Bird Varyantı
r2qkb1r/1ppbnppp/p1np4/4p3/B2PP3/2P2N2/PP3PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r2qkb1r/2p2ppp/p1n1b3/1p1pP3/4n3/1B3N2/PPP1QPPP/RNB2RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Howell Atağı
r2qkb1r/2p2ppp/p1n1b3/1p1pP3/4n3/1B3N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Ana Devam Yolu
r2qkb1r/2p2ppp/p1n1b3/1p1pP3/4n3/1B3N2/PPPN1PPP/R1BQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Bernstein Varyantı
r2qkb1r/2p2ppp/p1n1b3/1p1pP3/4n3/1BP2N2/PP3PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık
r2qkb1r/2p2ppp/p1n1b3/1pn1P1N1/3p4/1BP5/PP1N1PPP/R1BQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Karpov Gambiti
r2qkb1r/2p2ppp/p1n1b3/1pnpP3/8/1BP2N2/PP3PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Açık, Berlin Varyantı
r2qkb1r/2p2ppp/p1pp1n2/4p3/3PP1b1/5N2/PPP2PPP/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Steinitz Savunması Deferred, Lipnitsky Varyantı
r2qkb1r/pb1n1ppp/1pp1pn2/3p4/2PP4/1PN1PN2/P1Q2PPP/R1B1KB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Stoltz Varyantı
r2qkb1r/pb1n1ppp/1pp1pn2/3p4/2PP4/1PNBPN2/P1Q2PPP/R1B1K2R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Chigorin Savunması
r2qkb1r/pb1n1ppp/2p1pn2/1p6/3P4/2NBPN2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Wade Varyantı
r2qkb1r/pb1n1ppp/4p3/2pnP3/Np1P4/3B1N2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Wade Varyantı, Larsen Varyantı
r2qkb1r/pb1n1ppp/4p3/3nP3/Np1N4/3B4/PP3PPP/R1BQ1RK1 b kq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Wade Varyantı, Kaidanov Gambiti
r2qkb1r/pp1bpppp/2np1n2/6B1/3NP3/2N5/PPP2PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Modern Varyant
r2qkb1r/pp1bpppp/2np1n2/6B1/3NP3/2N5/PPPQ1PPP/R3KB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Richter-Rauzer Varyantı, Modern Varyant
r2qkb1r/pp1npppp/2p2n2/3p4/2PP2b1/5NP1/PP2PPBP/RNBQ1RK1 b kq	Slav Savunması	Slav Savunması, Modern Devam Yolu
r2qkb1r/pp2pppp/2n2n2/3p1b2/3P1B2/2N2N2/PP2PPPP/R2QKB1R w KQkq	Slav Savunması	Slav Savunması, Değişim Varyantı, Simetrik Devam Yolu
r2qkb1r/pp2pppp/2n2n2/3p4/2PP2b1/2N2N2/PP3PPP/R1BQKB1R w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı, Modern Savunma, Mieses Devam Yolu
r2qkb1r/pp2pppp/n1p2n2/4Nb2/P1pPP3/2N5/1P3PPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Çek Varyantı, Krause Atağı, Fazekas Gambiti
r2qkb1r/pp2pppp/n1p2n2/5b2/P1pP4/2N1PN2/1P3PPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Çek Varyantı, Lasker Varyantı
r2qkb1r/pp3ppp/2n2n2/1B1p4/3P2b1/2N2N2/PP3PPP/R1BQK2R w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı
r2qkb1r/pp3ppp/2n2n2/2pp4/3P2b1/2N2NP1/PP2PPBP/R1BQK2R w KQkq	Tarrasch Savunması	Tarrasch Savunması, Wagner Varyantı
r2qkb1r/ppp1p1pp/1nn1p3/2P5/3P2b1/5N2/PP4PP/RNBQKB1R b KQkq	Alekhine Savunması	Alekhine Savunması, Dört Piyon Atağı, Ilyin-Zhenevsky Varyantı
r2qkb1r/pppb1ppp/2Bp1n2/4p3/3PP3/2N2N2/PPP2PPP/R1BQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Steinitz Savunması, Nimzowitsch Atağı
r2qkb1r/pppb1ppp/2np1n2/1B6/3pP3/2N2N2/PPP2PPP/R1BQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Berlin Savunması, Kapalı Wolf Varyantı
r2qkb1r/pppnpppp/5n2/1B1P1b2/2PP4/5P2/PP4PP/RNBQK1NR b KQkq	İskandinav Savunması	İskandinav Savunması, Portekiz Gambiti, Jadoul Varyantı
r2qkb1r/pppnpppp/5n2/1B1P1b2/3P4/2N2P2/PPP3PP/R1BQK1NR b KQkq	İskandinav Savunması	İskandinav Savunması, Portekiz Gambiti, Melbourne Shuffle Varyantı
r2qkb1r/pppnpppp/5n2/3P4/3P2b1/8/PPP1BPPP/RNBQK1NR b KQkq	İskandinav Savunması	İskandinav Savunması, Portekiz Gambiti, Lusophobe Varyantı
r2qkbnr/1pp2pp1/p1p5/4p2p/4P1b1/5N1P/PPPP1PP1/RNBQ1RK1 w kq	İspanyol Açılışı	İspanyol Açılışı, Değişim Varyantı, Alapin Gambiti
r2qkbnr/1pp3pp/p1np4/4pb2/B7/2P2N2/PP1P1PPP/RNBQ1RK1 b kq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r2qkbnr/1ppb1p1p/p1np2p1/4p3/B2PP3/2P2N2/PP3PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması, Fianchetto Varyantı
r2qkbnr/1ppb1ppp/p1np4/4p3/B3P3/2P2N2/PP1P1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Morphy Savunması, Modern Steinitz Savunması
r2qkbnr/pbpp1ppp/1pn1p3/8/2PPP3/3B4/PP3PPP/RNBQK1NR w KQkq	İngiliz Savunması	İngiliz Savunması, Perrin Varyantı
r2qkbnr/pp1b1ppp/2n1p3/2ppP3/3P4/2P2N2/PP3PPP/RNBQKB1R w KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Euwe Varyantı
r2qkbnr/pp1bpp1p/2np2p1/1Bp1P3/8/5N2/PPPPQPPP/RNB2RK1 b kq	Sicilya Savunması	Sicilya Savunması, Moscow Varyantı, Dorfman Gambiti
r2qkbnr/pp1nppp1/2p3bp/7P/3P4/5NN1/PPP2PP1/R1BQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Klasik Varyant, Spassky Varyantı
r2qkbnr/pp1nppp1/2p3bp/8/3P3P/5NN1/PPP2PP1/R1BQKB1R w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Klasik Varyant
r2qkbnr/pp1npppp/2p5/3p4/6b1/5NP1/PPPPPPBP/RNBQ1RK1 w kq	Şah Hint Atağı	Şah Hint Atağı, Keres Varyantı
r2qkbnr/pp2pppp/2n5/8/Q2P4/8/PP2PPPP/RbB1KBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Baltic Savunması, Argentinian Gambiti
r2qkbnr/pp3ppp/2n1b3/3Q4/8/2N5/PP2PPPP/R1B1KBNR w KQkq	Tarrasch Savunması	Tarrasch Savunması, von Hennig Gambiti
r2qkbnr/pp3ppp/8/3pn3/8/8/PPP1NPPP/RNBQK2R b KQkq	Fil Açılışı	Fil Açılışı, Lisitsyn Varyantı
r2qkbnr/ppp1pppp/2n5/3p4/2PP2b1/5N2/PP2PPPP/RNBQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması, Ana Devam Yolu
r2qkbnr/ppp1pppp/2n5/3p4/Q1PP2b1/5N2/PP2PPPP/RNB1KB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Chigorin Savunması, Ana Devam Yolu, Alekhine Varyantı
r2qkbnr/ppp2p1p/2P5/8/2BP1pb1/2N2p2/PPP3PP/R1BQ1RK1 b kq	Viyana Açılışı	Viyana Açılışı, Pierce Gambiti, Rushmere Atağı
r2qkbnr/ppp2ppp/2n1b3/4P3/2Pp4/5NP1/PP2PP1P/RNBQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Fianchetto Varyantı, Be6 Devam Yolu
r2qkbnr/ppp2ppp/2n1p3/3p1b2/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Baltic Savunması, Pseudo-Chigorin
r2qkbnr/ppp2ppp/2n5/4P3/2Pp2b1/5NP1/PP2PP1P/RNBQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Fianchetto Varyantı, Bg4 Devam Yolu
r2qkbnr/ppp2ppp/2n5/4Pb2/2Pp4/5NP1/PP2PP1P/RNBQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Fianchetto Varyantı, Bf5 Devam Yolu
r2qkbnr/ppp2ppp/2npb3/4p3/2P5/2N3P1/PP1PPPBP/R1BQK1NR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Troger Savunması
r2qkbnr/pppb1ppp/2n5/3pp3/Q3P3/2P2N2/PP1P1PPP/RNB1KB1R w KQkq	Ponziani Açılışı	Ponziani Açılışı, Caro Gambiti
r2qkbnr/pppb1ppp/2np4/1B2p3/2PPP3/5N2/PP3PPP/RNBQK2R b KQkq	İspanyol Açılışı	İspanyol Açılışı, Steinitz Savunması, Semi-Duras Varyantı
r2qkbnr/pppn1ppp/3p4/4P3/4P1b1/5N2/PPP2PPP/RNBQKB1R w KQkq	Philidor Savunması	Philidor Savunması, Albin-Blackburne Gambiti
r2qkbnr/pppnpppp/8/3p4/6b1/5NP1/PPPPPPBP/RNBQK2R w KQkq	Şah Hint Atağı	Şah Hint Atağı, Keres Varyantı
r2qr1k1/pp2bpp1/2n1bn1p/3p4/3N4/2N1B1P1/PP2PPBP/2RQ1RK1 w -	Tarrasch Savunması	Tarrasch Savunması, Klasik Varyant, Chandler Varyantı
r2qrbk1/1bp2pp1/p1np1n1p/1p2p3/3PP3/PBP2N1P/1P1N1PP1/R1BQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Smyslov-Breyer-Zaitsev Hybrid
r3k1nr/ppp1qppp/2n5/4P3/1bPp4/5N1P/PP1BPPP1/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Krenosz Varyantı
r3k2r/pp1bnppp/2n1p3/q1ppP3/P2P4/2P2N2/2PB1PPP/R2QKB1R w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
r3k2r/pp1bnppp/2n1p3/q1ppP3/P2P4/2P2N2/2PQ1PPP/R1B1KB1R w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
r3k2r/ppp2ppp/2n1bP2/2b2qN1/2ppN3/8/PPP2PPP/R1BQR1K1 b kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Max Lange Atağı, Long Varyantı
r3kb1r/1b3ppp/p2ppn2/qpn1P1B1/3N4/1BN5/PPPQ1PPP/2KRR3 b kq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Ivkov Varyantı
r3kb1r/1bq2ppp/p3pn2/1p1P4/2p5/2N1PN2/PPQ2PPP/R1BR2K1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik, Flohr Varyantı
r3kb1r/1pp2ppp/p1p1b3/3q4/3PN3/8/PPP2PPP/R1BQR1K1 w kq	Dört At Açılışı	Dört At Açılışı, Spanish Varyantı, Spielmann Varyantı
r3kb1r/5ppp/b3pn2/1p1qN1B1/3p4/3B4/PP2QPPP/R4RK1 b kq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı, Rellstab Atağı
r3kb1r/pp1qpppp/2np1n2/2p5/3PP3/2P2N2/PP3PPP/RNBQ1RK1 b kq	Sicilya Savunması	Sicilya Savunması, Moscow Varyantı, Haag Gambiti
r3kb1r/ppp2ppp/2n1b3/3q2B1/3pN3/5N2/PPP2PPP/R2QR1K1 b kq	İtalyan Açılışı	İtalyan Açılışı, İskoç Gambiti, Anderssen Atağı, Ana Devam Yolu
r3kb1r/ppp2ppp/2n1bP2/5qN1/2ppN3/8/PPP2PPP/R1BQR1K1 w kq	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Max Lange Atağı, Rubinstein Varyantı
r3kb1r/ppqn1p1p/2p5/4nbp1/P1N2B2/2N3P1/1P2PPBP/R2QK2R w KQkq	Slav Savunması	Slav Savunması, Çek Varyantı, Carlsbad Varyantı, Morozevich Varyantı
r3kb1r/ppqn1ppp/2p2n2/4pb2/P1NP4/2N3P1/1P2PP1P/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Çek Varyantı, Carlsbad Varyantı
r3kbnr/1ppb1ppp/p1p5/8/3NP3/8/PPP2PPP/RNB1K2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Exchange, Alekhine Varyantı
r3kbnr/pp1b1ppp/1q2p3/3pP1N1/3n4/3B4/PP3PPP/RNBQ1RK1 b kq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Milner-Barry Gambiti, Sørensen Varyantı
r3kbnr/pp1b1ppp/1qn1p3/3pP3/3P4/3B1N2/PP3PPP/RNBQ1RK1 b kq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Milner-Barry Gambiti, Ana Devam Yolu
r3kbnr/pp1b1ppp/1qn1p3/3pP3/3p4/2PB1N2/PP3PPP/RNBQR1K1 b kq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Milner-Barry Gambiti, Hector Varyantı
r3kbnr/pp2pppp/2n5/3q4/3P2b1/5N2/PP3PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Barmen Savunması, Central Exchange
r3kbnr/pp2pppp/8/8/3n4/2N2P2/PP3P1P/R1B1KB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Barmen Savunması, Endgame Varyantı
r3r1k1/2qbbp1p/p2p1np1/npp1p3/3PP3/2P1NN1P/PPB2PP1/R1BQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Chigorin, Yugoslav Sistemi
r4b1r/ppp1kp2/2n1bN1p/q5p1/1P1p3B/5N2/P1P2PPP/R2QR1K1 b -	İtalyan Açılışı	İtalyan Açılışı, İki At Savunması, Yurdansky Atağı
r4rk1/2pqb1pp/p1n1p3/1p1pP3/4R3/1BP5/PP3PPP/RNBQ2K1 b -	İspanyol Açılışı	İspanyol Açılışı, Açık, Tarrasch Tuzağı
r4rk1/2pqbppp/p1n1b3/3pP3/2B1n3/5N2/PP2QPPP/RNBR2K1 w -	İspanyol Açılışı	İspanyol Açılışı, Açık, Howell Atağı, Ekstrom Varyantı
r4rk1/2q1bppp/p2p1n2/npp1p3/3PP3/2P1NQ2/PPB2PPP/R1B1R1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Alekhine Gambiti
r4rk1/pp1bqpp1/2n1pn1p/2p5/2BP4/2N1PN2/PPQ2PPP/R2R2K1 w -	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Lasker Savunması, Rus Varyantı
r4rk1/pp2ppbp/3p1np1/q4P2/4P1P1/2N1B3/PPP1Q2P/R4RK1 b -	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant, Stockholm Atağı
r4rk1/pp2ppbp/3pbnp1/q7/3BP3/1BN2P2/PPPQ2PP/R3K2R w KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Czerniak Varyantı
rn1q1rk1/1bpp1ppp/1p2pn2/p7/1bPP4/5NP1/PP1NPPBP/R1BQ1RK1 w -	Vezir Hint Savunması	Vezir Hint Savunması, Capablanca Varyantı
rn1q1rk1/1p3pbp/p2p1np1/2pP4/P3P1b1/2N2N2/1P2BPPP/R1BQ1RK1 w -	Benoni Savunması	Benoni Savunması, Klasik Varyant, Argentine Counterattack
rn1q1rk1/4ppbp/3p1np1/2pP4/4P3/2N2NP1/PP3PKP/R1BQ3R b -	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti, King Walk Varyantı
rn1q1rk1/pb1p1ppp/1p2pn2/2p5/1bPP4/2NBPN2/PP3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rn1q1rk1/pb1pbppp/1p2pn2/8/2PN4/1P1BP3/PB3PPP/RN1Q1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, Averbakh Varyantı
rn1q1rk1/pb1pbppp/1p2pn2/8/N1Pp4/P2BPN2/1P3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rn1q1rk1/pb2bppp/1p1ppn2/2p5/2PP4/1P1BPN2/PB1N1PPP/R2Q1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1q1rk1/pb2bppp/1p2pn2/2pp4/3P4/1P1BPN2/PBPN1PPP/R2Q1RK1 w -	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi
rn1q1rk1/pbp1bppp/1p2pn2/3p4/2PP4/1P1BPN2/PB1N1PPP/R2QK2R b KQ	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1q1rk1/pbp1bppp/1p2pn2/3p4/2PP4/2N2NP1/PP1BPPBP/R2Q1RK1 w -	Vezir Hint Savunması	Vezir Hint Savunması, Riumin Varyantı
rn1q1rk1/pbp1bppp/1p2pn2/3p4/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Vezir Hint Savunması	Vezir Hint Savunması, Klasik Varyant, Traditional Varyantı, Nimzowitsch Devam Yolu
rn1q1rk1/pbp1bppp/1p3n2/3p4/3P4/1PNBPN2/PB3PPP/R2QK2R b KQ	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1q1rk1/pbp1bppp/1p3n2/3pN1B1/3P4/2NBP3/PP3PPP/R2QK2R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Pillsbury Atağı
rn1q1rk1/pbp2ppp/1p1bpn2/3p4/2PP4/2NBPN2/PP3PPP/R1BQ1RK1 w -	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1q1rk1/pbp2ppp/1p2pn2/3p4/1bPP4/2NBPN2/PP3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Schlechter Savunması
rn1q1rk1/pbp2ppp/1p2pn2/3p4/1bPP4/5NP1/PP1NPPBP/R1BQ1RK1 w -	Vezir Hint Savunması	Vezir Hint Savunması, Capablanca Varyantı
rn1q1rk1/pbpp1ppp/1p2p3/6N1/2PP4/2n3P1/PPQ1PPBP/R3K2R b KQ	Bogo-Hint Savunması	Bogo-Hint Savunması, Monticelli Tuzağı
rn1q1rk1/pbpp1ppp/1p2pn2/8/1bPP4/2NBPN2/PP3PPP/R1BQ1RK1 b -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rn1q1rk1/pbpp1ppp/1p2pn2/8/1bPP4/2NBPN2/PP3PPP/R1BQK2R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rn1q1rk1/pbpp1ppp/1p2pn2/8/1bPP4/5NP1/PP1NPPBP/R1BQ1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, Capablanca Varyantı
rn1q1rk1/pbpp1ppp/1p2pn2/8/2PP4/2PBPN2/P4PPP/R1BQ1RK1 b -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rn1q1rk1/pbppbppp/1p2p3/8/2PP4/2Q2NP1/PP2PPBP/R1B2RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, Klasik Varyant, Traditional Varyantı, Ana Devam Yolu
rn1q1rk1/pbppbppp/1p2pn2/8/2PP4/1P3NP1/P3PPBP/RNBQ1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, Euwe Varyantı
rn1q1rk1/pbppbppp/1p2pn2/8/2PP4/2N2NP1/PP1BPPBP/R2Q1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, Riumin Varyantı
rn1q1rk1/pbppbppp/1p2pn2/8/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, Klasik Varyant, Traditional Varyantı
rn1q1rk1/pbppbppp/1p2pn2/8/2PP4/2NBPN2/PP3PPP/R1BQ1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1q1rk1/pbppbppp/1p2pn2/8/2PP4/5NP1/PP2PPBP/RNBQR1K1 b -	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Kramnik Varyantı
rn1q1rk1/pbppbppp/1p3n2/3p4/2P4N/6P1/PP2PPBP/RNBQ1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, Klasik Varyant, Polugaevsky Gambiti
rn1q1rk1/pbppbppp/1p3n2/3p4/2PN4/6P1/PP2PPBP/RNBQ1RK1 b -	Vezir Hint Savunması	Vezir Hint Savunması, Klasik Varyant, Taimanov Gambiti
rn1q1rk1/pp1nppbp/6p1/2p5/3PP1b1/1QN1BN2/PP3PPP/R3KB1R w KQ	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Yugoslav Varyantı
rn1q1rk1/pp2ppbp/2p2np1/3p1b2/2PP4/2NBPN2/PP3PPP/R1BQ1RK1 w -	Grünfeld Savunması	Grünfeld Savunması, Flohr Savunması
rn1q1rk1/pp2ppbp/2p2np1/3p4/2PP2b1/2NBPN2/PP3PPP/R1BQ1RK1 w -	Grünfeld Savunması	Grünfeld Savunması, Smyslov Savunması
rn1q1rk1/pp2ppbp/2pp1np1/5b2/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Larsen Savunması
rn1q1rk1/pp2ppbp/4bnp1/2Pp4/2P2B2/2N1P3/PP3PPP/2RQKBNR w K	Grünfeld Savunması	Grünfeld Savunması, Brinckmann Atağı, Grünfeld Gambiti, Botvinnik Varyantı
rn1q1rk1/pp2ppbp/5np1/3pNb2/3P4/2N3P1/PP2PPBP/R1BQ1RK1 b -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
rn1q1rk1/pp2ppbp/5np1/3pNb2/3P4/6P1/PP2PPBP/RNBQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
rn1q1rk1/pp3ppp/2p1p3/5b2/PbBPn1P1/2N1PN2/1P2QP1P/R1B2RK1 b -	Slav Savunması	Slav Savunması, Çek Varyantı, Hollanda Varyantı, Sämisch Varyantı
rn1q1rk1/pp3ppp/2p1pn2/5b2/PbBP4/2N1PN2/1P2QPPP/R1B2RK1 b -	Slav Savunması	Slav Savunması, Çek Varyantı, Klasik Sistemi, Ana Devam Yolu
rn1q1rk1/pp3ppp/2pb4/3p4/2PPn1b1/3B1N2/PP3PPP/RNBQR1K1 w -	Petrov Savunması	Petrov Savunması, Klasik Atak, Marshall Varyantı, Chinese Gambiti
rn1q1rk1/ppp1b1pp/1n2pp2/4Pb2/2PP4/2N2N2/PP2B1PP/R1BQ1RK1 w -	Alekhine Savunması	Alekhine Savunması, Dört Piyon Atağı, Korchnoi Varyantı
rn1q1rk1/ppp1ppbp/3p1np1/8/3PP1b1/2N2N2/PPP1BPPP/R1BQ1RK1 w -	Pirc Savunması	Pirc Savunması, Klasik Varyant, Quiet Sistemi, Parma Savunması
rn1q1rk1/ppp1ppbp/5np1/8/2QPP1b1/2N2N2/PP3PPP/R1B1KB1R w KQ	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Smyslov Varyantı
rn1q1rk1/ppp2ppp/3b4/3p4/2PPn1b1/3B1N2/PP3PPP/RNBQ1RK1 w -	Petrov Savunması	Petrov Savunması, Klasik Atak, Tarrasch Varyantı
rn1q1rk1/ppp2ppp/8/2bP1b2/4nPP1/5N2/PPP1Q2P/RNB1KB1R w KQ	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Tarrasch Varyantı
rn1q1rk1/ppp3pp/8/3P1p2/3Pn1b1/3B1N2/PP3PPb/RNBQR1K1 w -	Petrov Savunması	Petrov Savunması, Klasik Atak, Marshall Tuzağı
rn1q1rk1/pppnppbp/6p1/8/3PP1b1/1QN1BN2/PP3PPP/R3KB1R b KQ	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Smyslov Varyantı
rn1qk1nr/1bp1ppbp/p2p2p1/1p6/3PP3/2PB1N2/PP3PPP/RNBQ1RK1 w kq	St. George Savunması	St. George Savunması, San Jorge Varyantı
rn1qk1nr/ppp1ppbp/3p2p1/8/2PPP1b1/5N2/PP3PPP/RNBQKB1R w KQkq	Robatsch Savunması	Robatsch Savunması, Rossolimo Varyantı
rn1qk1nr/ppp2ppp/8/2b1p3/Q3P1b1/2P2N2/PP1P2PP/RNB1KB1R b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik Varyant, Euwe Atağı
rn1qk2r/1bpp1ppp/1p2pn2/p7/1bPP4/5NP1/PP1BPPBP/RN1QK2R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Yates Varyantı
rn1qk2r/1p2bppp/p2pbn2/4p3/4P3/1NN5/PPP1BPPP/R1BQ1RK1 w kq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Opocensky Varyantı, Modern Devam Yolu
rn1qk2r/4ppbp/b2p1np1/2pP4/8/2N2NP1/PP2PPBP/R1BQK2R b KQkq	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti, Fianchetto Varyantı
rn1qk2r/p1pp1ppp/bp2pn2/8/1bPP4/1P3NP1/P3PP1P/RNBQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Check Varyantı
rn1qk2r/p1pp1ppp/bp2pn2/8/1bPP4/2N1P3/PP2NPPP/R1BQKB1R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı, Fischer Varyantı
rn1qk2r/p1ppbppp/bp2pn2/8/2PP4/1P3NP1/P2BPP1P/RN1QKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Check Varyantı, Intermezzo Devam Yolu
rn1qk2r/pb1pbppp/1p2pn2/2p5/2P5/2N2NP1/PP1PPPBP/R1BQ1RK1 w kq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Hedgehog Savunması
rn1qk2r/pb1pbppp/1p2pn2/2p5/2PP4/3BPN2/PP3PPP/RNBQ1RK1 w kq	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1qk2r/pb1pbppp/1p2pn2/2p5/3P4/1P1BPN2/P1PN1PPP/R1BQK2R w KQkq	Sözde Vezir Hint Savunması	Sözde Vezir Hint Savunması
rn1qk2r/pb2bppp/1p2p3/3n4/3P4/2NB1N2/PP3PPP/R1BQ1RK1 w kq	Vezir Hint Savunması	Vezir Hint Savunması, Spassky System3
rn1qk2r/pbpp1pp1/1p2pn1p/8/1bPP3B/2N2N2/PP2PPPP/R2QKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov Varyantı
rn1qk2r/pbpp1ppp/1p2p3/8/1bPPn3/2NBPN2/PP3PPP/R1BQK2R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı, Ne4 ile
rn1qk2r/pbpp1ppp/1p2pn2/8/1bPP4/2NBPN2/PP3PPP/R1BQK2R b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rn1qk2r/pbpp1ppp/1p2pn2/8/1bPP4/4PN2/PP1N1PPP/R1BQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile, Bb4+ Devam Yolu
rn1qk2r/pbpp1ppp/1p2pn2/8/1bPP4/5NP1/PP2PPBP/RNBQK2R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Capablanca Varyantı
rn1qk2r/pbpp1ppp/1p2pn2/8/2PP4/P3PN2/1P1Q1PPP/R1B1KB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1qk2r/pbpp2pp/1p2p3/5p2/1bPPn3/2NBPN2/PPQ2PPP/R1B1K2R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rn1qk2r/pbpp2pp/1p2p3/5p2/2PPn3/2PBPN2/P1Q2PPP/R1B2RK1 b kq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rn1qk2r/pbppbppp/1p2p3/8/2PPn3/2N2NP1/PP1BPPBP/R2QK2R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Opocensky Varyantı
rn1qk2r/pbppbppp/1p2pn2/8/2PP4/2N2NP1/PP2PPBP/R1BQK2R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Anti-Queen Indian Sistemi
rn1qk2r/pbppbppp/1p2pn2/8/2PP4/5NP1/PP1BPPBP/RN1QK2R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Riumin Varyantı
rn1qk2r/pbppbppp/1p2pn2/8/2PP4/5NP1/PP2PPBP/RNBQ1RK1 b kq	Vezir Hint Savunması	Vezir Hint Savunması, Klasik Varyant
rn1qk2r/pbppbppp/1p2pn2/8/2PP4/5NP1/PP2PPBP/RNBQK2R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Traditional Varyantı
rn1qk2r/pbppbppp/1p2pn2/8/2PP4/P1N2N2/1P2PPPP/R1BQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Marco Savunması
rn1qk2r/pp3ppp/2p1pn2/4Nb2/PbpPP3/2N2P2/1P4PP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Çek Varyantı, Wiesbaden Varyantı, Sharp Devam Yolu
rn1qk2r/pp3ppp/2p1pn2/5b2/PbBP4/2N1PN2/1P3PPP/R1BQ1RK1 b kq	Slav Savunması	Slav Savunması, Çek Varyantı, Hollanda Varyantı
rn1qk2r/ppp1bpp1/5n1p/3p4/3P2bB/2N1P3/PP3PPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Carlsen Varyantı
rn1qk2r/ppp2ppp/5pb1/1Q6/1b1Pp1P1/2N5/PPP2P1P/R3KBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, von Popiel Gambiti, Zilbermints Varyantı
rn1qk2r/ppp2ppp/8/2bP1b2/4nP2/5N2/PPP1Q1PP/RNB1KB1R w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Charousek Gambiti, Ana Devam Yolu
rn1qkb1r/1b1p1ppp/p3pn2/1pp5/3PP3/2PB1N2/PP3PPP/RNBQ1RK1 w kq	Fransız Savunması	Fransız Savunması, St. George Savunması, Traditional Devam Yolu
rn1qkb1r/1b3ppp/p3pn2/1pp5/3P4/1B2PN2/PP2QPPP/RNB2RK1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Alekhine Sistemi, Ana Devam Yolu
rn1qkb1r/1b3ppp/p3pn2/1pp5/3P4/1BN1PN2/PP2QPPP/R1B2RK1 b kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Alekhine Sistemi, Ana Devam Yolu
rn1qkb1r/1b3ppp/p3pn2/1pp5/3P4/1BN1PN2/PP3PPP/R1BQ1RK1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Ana Devam Yolu
rn1qkb1r/1b3ppp/p3pn2/1pp5/3P4/2NBPN2/PP2QPPP/R1B2RK1 b kq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı
rn1qkb1r/1bp2ppp/p3pn2/1p6/3P4/1BN1PN2/PP3PPP/R1BQ1RK1 b kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Normal Varyant, .. a6 Sideline
rn1qkb1r/1p2pppp/p1p2n2/3p1b2/2PP4/2N1PN2/PP3PPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Chebanenko Varyantı
rn1qkb1r/1p3ppp/p2pbn2/4p3/4P3/1NN1B2P/PPP2PP1/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, İngiliz Atağı
rn1qkb1r/1p3ppp/p2pbn2/4p3/4P3/1NN1B3/PPP1BPPP/R2QK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Opocensky Varyantı
rn1qkb1r/1p3ppp/p2pbn2/4p3/4P3/1NN1BP2/PPP3PP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, İngiliz Atağı
rn1qkb1r/3ppp1p/b4np1/2pP4/5P2/2N5/PP2P1PP/R1BQKBNR b KQkq	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti, Central Storming Varyantı
rn1qkb1r/4pp1p/3p1np1/2pP4/4P3/2N3P1/PP3P1P/R1BQ1KNR b kq	Benko Gambiti	Benko Gambiti
rn1qkb1r/4pp1p/3p1np1/2pP4/4P3/2N5/PP2NPPP/R1BQ1K1R b kq	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti, Yugoslav
rn1qkb1r/4pp1p/b2p1np1/2pP4/8/2N2NP1/PP2PP1P/R1BQKB1R b KQkq	Benko Gambiti	Benko Gambiti, Fianchetto Varyantı
rn1qkb1r/4pp1p/b2p1np1/2pP4/8/2N5/PP1NPPPP/R1BQKB1R b KQkq	Benko Gambiti	Benko Gambiti, Nd2 Varyantı
rn1qkb1r/4pppp/b2p1n2/2pP4/4P3/2N5/PP3PPP/R1BQKBNR b KQkq	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti, Yugoslav
rn1qkb1r/p1pp1ppp/bp2pn2/8/2PP4/1P3NP1/P3PP1P/RNBQKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Nimzowitsch Varyantı, Quiet Devam Yolu
rn1qkb1r/p1pp1ppp/bp2pn2/8/2PP4/1Q3NP1/PP2PP1P/RNB1KB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Nimzowitsch Varyantı, Timman Devam Yolu
rn1qkb1r/p1pp1ppp/bp2pn2/8/2PP4/5NP1/PP2PP1P/RNBQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Nimzowitsch Varyantı
rn1qkb1r/p1pp1ppp/bp2pn2/8/Q1PP4/5NP1/PP2PP1P/RNB1KB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Nimzowitsch Varyantı, Nimzowitsch Atağı
rn1qkb1r/pb1p1p1p/1p2pnp1/2p5/2PP4/3BPN2/PP3PPP/RNBQ1RK1 w kq	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1qkb1r/pb1p1ppp/1p2pn2/2p5/2PP4/3BPN2/PP3PPP/RNBQ1RK1 b kq	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1qkb1r/pb1p1ppp/1p2pn2/2p5/2PP4/3BPN2/PP3PPP/RNBQK2R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Spassky System3
rn1qkb1r/pb1p1ppp/1p2pn2/2p5/2PP4/5NP1/PP2PPBP/RNBQK2R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Sämisch Varyantı
rn1qkb1r/pb1p1ppp/1p3n2/2pp2N1/2P5/6P1/PP2PPBP/RNBQK2R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Buerger Varyantı
rn1qkb1r/pb1p1ppp/1p3n2/2pp4/2P4N/6P1/PP2PPBP/RNBQK2R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Rubinstein Varyantı
rn1qkb1r/pb1ppppp/1p3n2/2p5/3P4/5NP1/PPP1PPBP/RNBQK2R w KQkq	Marienbad Sistemi	Marienbad Sistemi
rn1qkb1r/pb1ppppp/1p3n2/8/2PQ4/5NP1/PP2PPBP/RNB1K2R b KQkq	Marienbad Sistemi	Marienbad Sistemi, Berg Varyantı
rn1qkb1r/pbp2ppp/1p2p3/3n4/3P4/P1N1PN2/1P3PPP/R1BQKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Petrosian Atağı
rn1qkb1r/pbp2ppp/1p2p3/3n4/3P4/P1N2N2/1P1BPPPP/R2QKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Romanishin Atağı
rn1qkb1r/pbp2ppp/1p2p3/3n4/3P4/P1N2N2/1P2PPPP/R1BQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Modern Varyant
rn1qkb1r/pbp2ppp/1p2p3/3n4/3P4/P1N2N2/1PQ1PPPP/R1B1KB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Kasparov Atağı
rn1qkb1r/pbp2ppp/1p2p3/3n4/3PP3/P1N2N2/1P3PPP/R1BQKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Polovodin Gambiti
rn1qkb1r/pbp2ppp/1p2p3/3n4/Q2P4/P1N2N2/1P2PPPP/R1B1KB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Rashkovsky Atağı
rn1qkb1r/pbp2ppp/1p2pn2/3p4/2PP4/2N1PN2/PP3PPP/R1BQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rn1qkb1r/pbp2ppp/1p2pn2/3p4/2PP4/3BPN2/PP3PPP/RNBQK2R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Spassky Sistemi
rn1qkb1r/pbp2ppp/1p2pn2/3p4/2PP4/P1N2N2/1P2PPPP/R1BQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Ana Devam Yolu
rn1qkb1r/pbp2ppp/1p3n2/3p4/3P4/P1N2N2/1P2PPPP/R1BQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Klasik Varyant
rn1qkb1r/pbpp1p1p/1p2pnp1/8/2PP4/P1N2N2/1P2PPPP/R1BQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Hedgehog Varyantı
rn1qkb1r/pbpp1p2/1p2p2p/6pn/2PP4/2N2NB1/PP2PPPP/R2QKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov Varyantı, Botvinnik Atağı
rn1qkb1r/pbpp1ppp/1p2p3/8/2PPn3/P1N2N2/1P2PPPP/R1BQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı, Andersson Varyantı
rn1qkb1r/pbpp1ppp/1p2pn2/8/2P1P3/2NB1N2/PP1P1PPP/R1BQK2R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Queen Indian Varyantı
rn1qkb1r/pbpp1ppp/1p2pn2/8/2P5/5NP1/PP1PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Queen Indian Dizilişi
rn1qkb1r/pbpp1ppp/1p2pn2/8/2PP4/3BPN2/PP3PPP/RNBQK2R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Spassky Sistemi
rn1qkb1r/pbpp1ppp/1p2pn2/8/2PP4/4PN2/PP3PPP/RNBQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Spassky Sistemi
rn1qkb1r/pbpp1ppp/1p2pn2/8/2PP4/5NP1/PP2PP1P/RNBQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Traditional Devam Yolu
rn1qkb1r/pbpp1ppp/1p2pn2/8/2PP4/P1N2N2/1P2PPPP/R1BQKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov-Petrosian Varyantı
rn1qkb1r/pbpp1ppp/1p2pn2/8/2PP4/P4N2/1PQ1PPPP/RNB1KB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Petrosian Varyantı, Farago Savunması
rn1qkb1r/pbpp2pp/1p2p2n/5P2/2PP4/5P2/PP4PP/RNBQKBNR w KQkq	İngiliz Savunması	İngiliz Savunması, Poli Gambiti
rn1qkb1r/pbpp2pp/1p2pn2/5P2/2PP4/2N5/PP3PPP/R1BQKBNR w KQkq	İngiliz Savunması	İngiliz Savunması, Kabul Edilen Hartlaub Gambiti
rn1qkb1r/pbpppp1p/1p3np1/8/2P5/5NP1/PP1PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, King Indian Dizilişi, Double Fianchetto
rn1qkb1r/pp1bpppp/3p1n2/8/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kupreichik Varyantı
rn1qkb1r/pp1n1ppp/4p3/3pNb2/3P4/2N1P3/PP3PPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Quiet Varyantı, Amsterdam Varyantı
rn1qkb1r/pp2pp1p/2pp1np1/8/3PP1b1/2N1B3/PPPQ1PPP/R3KBNR w KQkq	Pirc Savunması	Pirc Savunması, 150 Atağı, Inner Doll Savunması
rn1qkb1r/pp2ppp1/2p2n1p/3p1b2/8/3P1NP1/PPP1PPBP/RNBQ1RK1 w kq	Şah Hint Atağı	Şah Hint Atağı, Bf5 ile
rn1qkb1r/pp2ppp1/2p2n1p/5b2/2p5/3P1NP1/PP2PPBP/RNBQ1RK1 w kq	Şah Hint Atağı	Şah Hint Atağı, Bf5 ile
rn1qkb1r/pp2pppp/2p2n2/1B1P4/3P2b1/8/PPP2PPP/RNBQK1NR w KQkq	İskandinav Savunması	İskandinav Savunması, Portekiz Gambiti, Elbow Varyantı
rn1qkb1r/pp2pppp/2p2n2/3p1b2/2P5/1P1P1N2/PB2PPPP/RN1QKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, New York Sistemi
rn1qkb1r/pp2pppp/2p2n2/3p1b2/2P5/1P2PN2/PB1P1PPP/RN1QKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, New York Sistemi
rn1qkb1r/pp2pppp/2p2n2/3p1b2/2P5/1P3N2/PB1PPPPP/RN1QKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, New York Sistemi
rn1qkb1r/pp2pppp/2p2n2/3p1b2/2P5/1P3NP1/P2PPP1P/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, London Defensive Sistemi
rn1qkb1r/pp2pppp/2p2n2/3p1b2/2P5/1P3NP1/P2PPPBP/RNBQK2R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, London Defensive Sistemi
rn1qkb1r/pp2pppp/2p2n2/3p1b2/2P5/1P3NP1/PB1PPP1P/RN1QKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, London Defensive Sistemi
rn1qkb1r/pp2pppp/2p2n2/3p1b2/2P5/5NP1/PP1PPPBP/RNBQK2R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, g3 ile
rn1qkb1r/pp2pppp/2p2n2/3p1b2/2PP4/4PN2/PP3PPP/RNBQKB1R w KQkq	Slav Savunması	Slav Savunması, Quiet Varyantı, Schallopp Savunması
rn1qkb1r/pp2pppp/2p2n2/3p1b2/8/5NP1/PPPPPPBP/RNBQ1RK1 w kq	Şah Hint Atağı	Şah Hint Atağı, Bf5 ile
rn1qkb1r/pp2pppp/2p2n2/3p4/2P3b1/1P1P1N2/PB2PPPP/RN1QKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Capablanca Varyantı
rn1qkb1r/pp2pppp/2p2n2/3p4/2P3b1/1P2PN2/PB1P1PPP/RN1QKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Capablanca Varyantı
rn1qkb1r/pp2pppp/2p2n2/3p4/2P3b1/1P3N2/PB1PPPPP/RN1QKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Capablanca Varyantı
rn1qkb1r/pp2pppp/2p2n2/3p4/2P3b1/1P3NP1/P2PPP1P/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Torre Sistemi
rn1qkb1r/pp2pppp/2p2n2/3p4/2P3b1/1P3NP1/P2PPPBP/RNBQK2R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Torre Sistemi
rn1qkb1r/pp2pppp/2p2n2/3p4/2P3b1/1P3NP1/PB1PPP1P/RN1QKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Torre Sistemi
rn1qkb1r/pp2pppp/2p2n2/3p4/2PP2b1/4PN2/PP3PPP/RNBQKB1R w KQkq	Slav Savunması	Slav Savunması, Quiet Varyantı, Pin Savunması
rn1qkb1r/pp2pppp/2p2n2/3p4/3P2b1/5NP1/PPP1PPBP/RNBQK2R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Simetrik Varyant, Pseudo-Catalan
rn1qkb1r/pp2pppp/2p2n2/3p4/6b1/5NP1/PPPPPPBP/RNBQ1RK1 w kq	Şah Hint Atağı	Şah Hint Atağı, Yugoslav Varyantı
rn1qkb1r/pp2pppp/2p2n2/4Nb2/P1pP4/2N5/1P2PPPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Çek Varyantı, Krause Atağı
rn1qkb1r/pp2pppp/2p2n2/5b2/P1pP3N/2N5/1P2PPPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Çek Varyantı, Bled Atağı
rn1qkb1r/pp2pppp/2p2n2/5b2/P1pP4/2N1PN2/1P3PPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Çek Varyantı, Klasik Sistemi
rn1qkb1r/pp2pppp/2p2n2/5b2/P1pP4/2N2N2/1P2PPPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Çek Varyantı
rn1qkb1r/pp2pppp/2p2n2/8/3P2P1/2N2Q1P/PPP5/R1B1KB1R b KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Teichmann Savunması, Seidel-Hall Atağı
rn1qkb1r/pp2pppp/2p2n2/8/3P4/2N1BQ1P/PPP3P1/R3KB1R b KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Teichmann Savunması, Klasik Varyant
rn1qkb1r/pp2pppp/2p2n2/8/3P4/2N4P/PPP2QP1/R1B1KB1R b KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Teichmann Savunması, Ciesielski Varyantı
rn1qkb1r/pp2pppp/2p2n2/8/P1pP2b1/2N2N2/1P2PPPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Steiner Varyantı
rn1qkb1r/pp2pppp/2pp4/3nP3/3P2b1/5N2/PPP1BPPP/RNBQK2R w KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Flohr Varyantı
rn1qkb1r/pp2pppp/5n2/3p1b2/3P4/2N1PN2/PP3PPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Değişim Varyantı, Schallopp Varyantı
rn1qkb1r/pp3pp1/2p1pn1p/3p1b2/2P5/3P1NP1/PP2PPBP/RNBQ1RK1 w kq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, g3 ile
rn1qkb1r/pp3ppp/2p1pn2/3p1b2/2P5/1P3NP1/PB1PPPBP/RN1QK2R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, London Defensive Sistemi
rn1qkb1r/pp3ppp/2p1pn2/3p1b2/2P5/3P1NP1/PP2PPBP/RNBQ1RK1 b kq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, g3 ile
rn1qkb1r/pp3ppp/2p1pn2/3p1b2/2PP4/2N1PN2/PP3PPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Quiet Varyantı, Schallopp Savunması
rn1qkb1r/pp3ppp/2p1pn2/3p1b2/7N/3P2P1/PPP1PPBP/RNBQ1RK1 b kq	Şah Hint Atağı	Şah Hint Atağı, Bf5 ile
rn1qkb1r/pp3ppp/2p1pn2/3p1b2/8/3P1NP1/PPPNPPBP/R1BQ1RK1 b kq	Şah Hint Atağı	Şah Hint Atağı, Bf5 ile
rn1qkb1r/pp3ppp/2p1pn2/3p4/2P3b1/1P3NP1/PB1PPPBP/RN1QK2R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Torre Sistemi
rn1qkb1r/pp3ppp/2p1pn2/3p4/2PP2b1/5NP1/PP2PPBP/RNBQ1RK1 b kq	Slav Savunması	Slav Savunması, Modern Devam Yolu
rn1qkb1r/pp3ppp/2p1pn2/3p4/3P2b1/5NP1/PPP1PPBP/RNBQ1RK1 w kq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Simetrik Varyant, Pseudo-Catalan
rn1qkb1r/pp3ppp/2p1pn2/4Nb2/P1pP4/2N5/1P2PPPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Çek Varyantı, Wiesbaden Varyantı
rn1qkb1r/ppp1pppp/1n1p4/3PP3/2P3b1/5N2/PP3PPP/RNBQKB1R b KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Vitolins Atağı
rn1qkb1r/ppp1pppp/1n1p4/4P3/2PP2b1/5N2/PP2BPPP/RNBQK2R b KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Alekhine Gambiti
rn1qkb1r/ppp1pppp/1n1p4/4Pb2/2PP1P2/8/PP4PP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Dört Piyon Atağı, Trifunovic Varyantı
rn1qkb1r/ppp1pppp/3p1n2/5b2/2PP4/2N2P2/PP2P1PP/R1BQKBNR b KQkq	Eski Hint Savunması	Eski Hint Savunması, Janowski Varyantı, Ana Devam Yolu
rn1qkb1r/ppp1pppp/3p1n2/5b2/2PP4/2N3P1/PP2PP1P/R1BQKBNR b KQkq	Eski Hint Savunması	Eski Hint Savunması, Janowski Varyantı, Fianchetto Varyantı
rn1qkb1r/ppp1pppp/3p1n2/5b2/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Eski Hint Savunması	Eski Hint Savunması, Janowski Varyantı
rn1qkb1r/ppp1pppp/3p1n2/5b2/2PPP3/2N5/PP3PPP/R1BQKBNR b KQkq	Eski Hint Savunması	Eski Hint Savunması, Janowski Varyantı, Grinberg Gambiti
rn1qkb1r/ppp1pppp/3p1n2/8/2PP2b1/5N2/PP2PPPP/RNBQKB1R w KQkq	Eski Hint Savunması	Eski Hint Savunması, Tartakower-Indian
rn1qkb1r/ppp1pppp/3p4/3nP3/2PP2b1/5N2/PP3PPP/RNBQKB1R b KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Alekhine Varyantı
rn1qkb1r/ppp1pppp/3p4/3nP3/3P2b1/5N1P/PPP2PP1/RNBQKB1R b KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Panov Varyantı
rn1qkb1r/ppp1pppp/3p4/3nP3/3P2b1/5N2/PPP2PPP/RNBQKB1R w KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Ana Devam Yolu
rn1qkb1r/ppp1pppp/4bn2/8/2pP4/4PN2/PP3PPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Winawer Savunması
rn1qkb1r/ppp1pppp/5B2/3p1b2/3P4/2N5/PPP1PPPP/R2QKBNR b KQkq	Richter-Veresov Atağı	Richter-Veresov Atağı, Veresov Varyantı
rn1qkb1r/ppp1pppp/5n2/3P1b2/2PP4/5P2/PP4PP/RNBQKBNR b KQkq	İskandinav Savunması	İskandinav Savunması, Portekiz Gambiti, Banker Varyantı
rn1qkb1r/ppp1pppp/5n2/3P1b2/3P2P1/5P2/PPP4P/RNBQKBNR b KQkq	İskandinav Savunması	İskandinav Savunması, Portekiz Gambiti, Correspondence Refutation
rn1qkb1r/ppp1pppp/5n2/3P4/3P2b1/5N2/PPP2PPP/RNBQKB1R b KQkq	İskandinav Savunması	İskandinav Savunması, Portekiz Gambiti, Klasik Varyant
rn1qkb1r/ppp1pppp/5n2/3P4/3P2b1/8/PPP1BPPP/RNBQK1NR b KQkq	İskandinav Savunması	İskandinav Savunması, Portekiz Gambiti, Wuss Varyantı
rn1qkb1r/ppp1pppp/5n2/3P4/3P2b1/8/PPP2PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Portekiz Gambiti
rn1qkb1r/ppp1pppp/5n2/3p1b2/3P4/4PN2/PPP2PPP/RNBQKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi, Anti-Colle
rn1qkb1r/ppp1pppp/5n2/3p1b2/3PP2B/2N2P2/PPP3PP/R2QKBNR b KQkq	Trompowsky Atağı	Trompowsky Atağı, Edge Varyantı, Hergert Gambiti
rn1qkb1r/ppp1pppp/5n2/3p1bB1/3P4/2N2P2/PPP1P1PP/R2QKBNR b KQkq	Richter-Veresov Atağı	Richter-Veresov Atağı, Richter Varyantı
rn1qkb1r/ppp1pppp/5n2/3p1bB1/3P4/2N5/PPP1PPPP/R2QKBNR w KQkq	Richter-Veresov Atağı	Richter-Veresov Atağı
rn1qkb1r/ppp1pppp/5n2/5b2/2BPp3/2N2P2/PPP3PP/R1BQK1NR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Zeller Savunması, Soller Atağı
rn1qkb1r/ppp1pppp/5n2/5b2/3P4/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Gunderam Savunması
rn1qkb1r/ppp1pppp/5n2/5b2/3Pp3/2N2P2/PPP3PP/R1BQKBNR w KQkq	Reddedilen Blackmar-Diemer Gambiti	Reddedilen Blackmar-Diemer Gambiti, Vienna Savunması
rn1qkb1r/ppp1pppp/5n2/8/2pP2b1/4PN2/PP3PPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Janowski-Larsen Varyantı
rn1qkb1r/ppp1pppp/5n2/8/3P2b1/2N2N2/PPP2PPP/R1BQKB1R w KQkq	İskandinav Savunması	İskandinav Savunması, Valencian Varyantı, Ana Devam Yolu
rn1qkb1r/ppp1pppp/5n2/8/3P2b1/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Teichmann Savunması
rn1qkb1r/ppp1pppp/8/3n4/3P2b1/5N2/PPP2PPP/RNBQKB1R w KQkq	İskandinav Savunması	İskandinav Savunması, Modern Varyant, Gipslis Varyantı
rn1qkb1r/ppp2ppp/4pn2/4N3/3Pb1P1/2N5/PPP4P/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Gunderam Savunması, Stader Varyantı
rn1qkb1r/ppp2ppp/8/3pP3/4n1b1/2N2N2/PPPPQ1PP/R1B1KB1R b KQkq	Viyana Açılışı	Viyana Açılışı, Viyana Gambiti, Kaufmann Varyantı
rn1qkbnr/1b1p1ppp/p3p3/1p6/3NP3/2N3P1/PPP2PBP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Knight Varyantı
rn1qkbnr/1bpp1ppp/p3p3/1p6/3PP3/3B1N2/PPP2PPP/RNBQK2R w KQkq	St. George Savunması	St. George Savunması, Polonya Varyantı
rn1qkbnr/1pp2ppp/p3p3/3P4/2B3b1/4PN2/PP3PPP/RNBQK2R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Alekhine Savunması, Alatortsev Varyantı
rn1qkbnr/p1ppp2p/1p4p1/5P1Q/3P4/3B4/PPP2PbP/RNB1K1NR w KQkq	Owen Savunması	Owen Savunması, Matovinsky Gambiti
rn1qkbnr/p1pppppp/bp6/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Owen Savunması	Owen Savunması, Guatemala Savunması
rn1qkbnr/pbp2ppp/1p2p3/3p4/2P5/5NP1/PP1PPPBP/RNBQ1RK1 b kq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Catalan Savunması
rn1qkbnr/pbpp1ppp/1p6/4p3/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	İngiliz Savunması	İngiliz Savunması, Eastbourne Gambiti
rn1qkbnr/pbpp1ppp/1p6/4p3/3PP3/5P2/PPP3PP/RNBQKBNR w KQkq	Owen Savunması	Owen Savunması, Wind Gambiti
rn1qkbnr/pbpp2pp/1p2p3/3P1p2/2P1P3/2N5/PP3PPP/R1BQKBNR b KQkq	İngiliz Savunması	İngiliz Savunması, Reddedilen Hartlaub Gambiti
rn1qkbnr/pbppp1pp/1p3p2/8/2PPP3/8/PP3PPP/RNBQKBNR w KQkq	Owen Savunması	Owen Savunması, Unicorn Varyantı
rn1qkbnr/pbpppppp/1p6/6B1/3PP3/8/PPP2PPP/RN1QKBNR b KQkq	Owen Savunması	Owen Savunması, Naselwaus Gambiti
rn1qkbnr/pbpppppp/1p6/8/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Owen Savunması	Owen Savunması, Smith Gambiti
rn1qkbnr/pbpppppp/8/1B6/3PP3/8/PPP2PPP/RNBQK1NR b KQkq	Polonya Savunması	Polonya Savunması, Kabul Edilen Spassky Gambiti
rn1qkbnr/pbpppppp/8/1P6/8/8/1PPPPPPP/RNBQKBNR w KQkq	Ware Açılışı	Ware Açılışı, Wing Gambiti
rn1qkbnr/pp1bpppp/3p4/1Bp5/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Moscow Varyantı, Ana Devam Yolu
rn1qkbnr/pp2ppp1/2p1N1bp/8/3P4/5N2/PPP2PPP/R1BQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Martian Gambiti
rn1qkbnr/pp2pppp/2p3b1/8/3P1P2/6N1/PPP3PP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Klasik Varyant, Maróczy Atağı
rn1qkbnr/pp2pppp/2p3b1/8/3P3P/6N1/PPP2PP1/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Klasik Varyant, Ana Devam Yolu
rn1qkbnr/pp2pppp/2p3b1/8/3P4/6NN/PPP2PPP/R1BQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Klasik Varyant, Flohr Varyantı
rn1qkbnr/pp2pppp/2p5/3p1b2/2P5/1P3N2/P2PPPPP/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Bogoljubow Varyantı
rn1qkbnr/pp2pppp/2p5/3p1b2/2P5/1P3N2/PB1PPPPP/RN1QKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Bogoljubow Varyantı
rn1qkbnr/pp2pppp/2p5/3p3b/4P3/2N2N1P/PPPP1PP1/R1BQKB1R w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İki At Atağı, Mindeno Varyantı, Retreat Devam Yolu
rn1qkbnr/pp2pppp/2p5/3p4/2P3b1/1P3N2/P2PPPPP/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Bogoljubow Varyantı
rn1qkbnr/pp2pppp/2p5/3p4/4P1b1/2N2N2/PPPP1PPP/R1BQKB1R w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İki At Atağı, Mindeno Varyantı
rn1qkbnr/pp2pppp/2p5/3p4/4P3/2N2b1P/PPPP1PP1/R1BQKB1R w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İki At Atağı, Mindeno Varyantı, Exchange Devam Yolu
rn1qkbnr/pp2pppp/2p5/3pPb2/1P1P4/8/P1P2PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı, Prins Atağı
rn1qkbnr/pp2pppp/2p5/3pPb2/3P2P1/8/PPP2P1P/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı, Bayonet Atağı
rn1qkbnr/pp2pppp/2p5/3pPb2/3P3P/8/PPP2PP1/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı, Tal Varyantı
rn1qkbnr/pp2pppp/2p5/3pPb2/3P4/2N5/PPP2PPP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı, Van der Wiel Atağı
rn1qkbnr/pp2pppp/2p5/3pPb2/3P4/5N2/PPP2PPP/RNBQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı, Short Varyantı
rn1qkbnr/pp2pppp/2p5/3pPb2/3P4/8/PPP1NPPP/RNBQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı, Bronstein Varyantı
rn1qkbnr/pp2pppp/2p5/5b2/3PN3/8/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Klasik Varyant
rn1qkbnr/pp3ppp/2p1p3/3p1b2/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Baltic Savunması, Pseudo-Slav
rn1qkbnr/pp3ppp/2p1p3/3pPb2/3P4/2P5/PP2BPPP/RNBQK1NR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Advance, Short Varyantı
rn1qkbnr/pp3ppp/4p1b1/2ppP3/3P2PP/2N5/PPP1NP2/R1BQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı, Van der Wiel Atağı
rn1qkbnr/ppp1pppp/3p4/8/3P2b1/5N2/PPP1PPPP/RNBQKB1R w KQkq	Wade Savunması	Wade Savunması
rn1qkbnr/ppp1pppp/3p4/8/4P1b1/5N2/PPPP1PPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Wade Savunması
rn1qkbnr/ppp1pppp/4b3/8/2p5/4PN2/PP1P1PPP/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Réti Gambiti, Keres Varyantı
rn1qkbnr/ppp1pppp/8/3p1b2/1P6/8/PBPPPPPP/RN1QKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Baltic Savunması
rn1qkbnr/ppp1pppp/8/3p1b2/2PP4/1Q6/PP2PPPP/RNB1KBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Baltic Savunması, Queen Atağı
rn1qkbnr/ppp1pppp/8/3p1b2/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Baltic Savunması
rn1qkbnr/ppp1pppp/8/3p1b2/3P4/2N5/PPP1PPPP/R1BQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı, Alburt Savunması
rn1qkbnr/ppp1pppp/8/3p2B1/3P2b1/8/PPP1PPPP/RN1QKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Levitsky Atağı, Welling Varyantı
rn1qkbnr/ppp1pppp/8/3p4/2P3b1/8/PP1PPPBP/RNBQK1NR b KQkq	Grob Açılışı	Grob Açılışı, Grob Gambiti, Fritz Gambiti
rn1qkbnr/ppp1pppp/8/3p4/3P2b1/2N5/PPP1PPPP/R1BQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı, Anti-Veresov
rn1qkbnr/ppp1pppp/8/3p4/3P2b1/5N2/PPP1PPPP/RNBQKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Anti-Torre
rn1qkbnr/ppp1pppp/8/3p4/6b1/5NP1/PPPPPP1P/RNBQKB1R w KQkq	Şah Hint Atağı	Şah Hint Atağı, Keres Varyantı
rn1qkbnr/ppp1pppp/8/5b2/3Pp3/2N5/PPP2PPP/R1BQKBNR w KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Zeller Savunması
rn1qkbnr/ppp1pppp/8/8/2Pp2b1/8/PP1PPPBP/RNBQK1NR w KQkq	Grob Açılışı	Grob Açılışı, Romford Karşı Gambiti
rn1qkbnr/ppp2p2/3p4/6p1/2B1Ppp1/5N2/PPPP2P1/RNBQ1RK1 w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Middleton Karşı Gambiti
rn1qkbnr/ppp2ppp/2b1p3/8/3PN3/5N2/PPP2PPP/R1BQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Rubinstein Varyantı, Fort Knox Varyantı
rn1qkbnr/ppp2ppp/3p4/4p3/2P3b1/2N2N2/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Smyslov Savunması
rn1qkbnr/ppp2ppp/3pb3/4P3/2P5/8/PP2PPPP/RNBQKBNR w KQkq	Rat Savunması	Rat Savunması, English Rat, Pounds Gambiti
rn1qkbnr/ppp2ppp/4b3/3pp2Q/8/2N1P3/PPPP1PPP/R1B1KBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Hulsemann Gambiti
rn1qkbnr/ppp2ppp/4b3/8/8/8/PPPP1PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Boehnke Gambiti
rn1qkbnr/ppp2ppp/4p3/3p1b2/2PP4/1QN5/PP2PPPP/R1B1KBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Baltic Savunması, Queen Atağı Deferred
rn1qkbnr/ppp2ppp/8/3p4/5p2/6PB/PPPPP2P/RNBQ1RK1 b kq	Macar Açılışı	Macar Açılışı, Paris Gambiti
rn1qkbnr/ppp2ppp/8/3p4/8/6PB/PPPPP3/RNBQ1RK1 b kq	Amar Açılışı	Amar Açılışı, Paris Gambiti, Gent Gambiti
rn1qkbnr/pppb1ppp/3p4/4P3/4P3/8/PPP2PPP/RNBQKBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Philidor Gambiti
rn1qkbnr/pppb1ppp/3p4/4p3/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Philidor Savunması	Philidor Savunması, Philidor Gambiti
rn1qkbnr/pppb1ppp/3p4/8/3QP3/5N2/PPP2PPP/RNB1KB1R w KQkq	Philidor Savunması	Philidor Savunması, Boden Varyantı
rn1qkbnr/pppb1ppp/4p3/3pP3/3P4/8/PPP2PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Extended Bishop Swap
rn1r2k1/ppp1qpp1/4b2p/3p4/2PP4/1Q2PN2/P4PPP/R3KB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Lasker Savunması, Bernstein Varyantı, Mar del Plata Gambiti
rn2k2r/p1ppqppp/bp2pn2/8/1bPP4/1P3NP1/P2BPP1P/RN1QKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı, Check Varyantı, Modern Devam Yolu
rn2kb1r/pp2pppp/2p2n2/5b2/1qBP1B2/2N5/PPP1NPPP/R2QK2R w KQkq	İskandinav Savunması	İskandinav Savunması, Schiller-Pytel Varyantı, Modern Varyant
rn2kb1r/pp2pppp/2p2n2/q3Nb2/3P2P1/2N5/PPP2P1P/R1BQKB1R b KQkq	İskandinav Savunması	İskandinav Savunması, Grünfeld Varyantı
rn2kb1r/pp2pppp/5n2/2pq4/3P2b1/2P2N2/PP3PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Barmen Savunması, Modern Devam Yolu
rn2kb1r/ppp1pppp/5n2/5bN1/3qp3/2N5/PPPPQPPP/R1B1KB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Tennison Gambiti, Brigg Tuzağı
rn2kb1r/ppp1pppp/5n2/q4b2/3P4/2N2N2/PPP2PPP/R1BQKB1R w KQkq	İskandinav Savunması	İskandinav Savunması, Klasik Varyant
rn2kb1r/ppp1pppp/5n2/q7/3P2b1/2N2N1P/PPP2PP1/R1BQKB1R b KQkq	İskandinav Savunması	İskandinav Savunması, Lasker Varyantı
rn2kbnr/pp1b1ppp/1q2p3/2ppP3/3P4/2P2N2/PP3PPP/RNBQKB1R w KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Wade Varyantı
rn2kbnr/pp1qpppp/3p4/2p5/2P1P3/5N2/PP1P1PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Moscow Varyantı, Sokolsky Varyantı
rn2kbnr/pp2pppp/1qp5/3pPb2/3P4/2N5/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı, Van der Wiel Atağı, Dreyev Savunması
rn2kbnr/ppp2ppp/8/q3p3/3P2b1/2N2N2/PPP2PPP/R1BQKB1R w KQkq	İskandinav Savunması	İskandinav Savunması, Anderssen Counterattack, Collijn Varyantı
rn3rk1/p1p1qpp1/1p2b2p/3p4/3P4/4PN2/PP3PPP/2RQKB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tartakower Savunması
rn3rk1/pb1pqppp/1p2pn2/2p5/NbPP4/3BPN2/PP3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rnb1k1nr/3p1ppp/pq2p3/1pb5/3NP1Q1/2NBB3/PPP2PPP/R3K2R b KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Wing Atağı, Christiansen Dream
rnb1k1nr/p3qppp/2p1p3/1p6/PbpP4/2N1PN2/1P1B1PPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Slav, Koomen Varyantı
rnb1k1nr/p4ppp/1qp1p3/1p6/PbpP4/2N1PN2/1P1B1PPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Slav, Junge Varyantı
rnb1k1nr/pp1ppp1p/6p1/2P5/4P3/2q2N2/P1P2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Hyperaccelerated Pterodactyl, Değişim Varyantı
rnb1k1nr/pp1ppp1p/6p1/q1P5/4P3/2P2N2/P1P2PPP/R1BQKB1R b KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Sicilian, Pteranodon
rnb1k1nr/pp1ppp1p/6p1/q1P5/4P3/2P5/P1P2PPP/R1BQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Eastern, Pteranodon
rnb1k1nr/pp1ppp1p/6p1/q1pP4/2P5/2P5/P3PPPP/R1BQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Fianchetto, Queen Pteranodon
rnb1k1nr/pp1ppp1p/6p1/q1pP4/4P3/2P5/P1P2PPP/R1BQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Eastern, Benoni Pteranodon
rnb1k1nr/pp1pppbp/1q4p1/2p5/2PPP3/5N2/PP3PPP/RNBQKB1R w KQkq	Modern Savunma	Modern Savunma, Semi-Averbakh Varyantı, Polonya Varyantı
rnb1k1nr/pp1pppbp/6p1/q1P5/4P3/2N2N2/PPP2PPP/R1BQKB1R b KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Sicilian, Rhamphorhynchus
rnb1k1nr/pp1pppbp/6p1/q1P5/4P3/2N5/PPP2PPP/R1BQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Eastern, Rhamphorhynchus
rnb1k1nr/pp1pppbp/6p1/q1P5/4P3/5N2/PPP2PPP/RNBQKB1R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Western, Rhamphorhynchus
rnb1k1nr/pp1pppbp/6p1/q1P5/4P3/6P1/PPP2P1P/RNBQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Fianchetto, Rhamphorhynchus
rnb1k1nr/pp1pppbp/6p1/q1P5/8/4PN2/PPP2PPP/RNBQKB1R w KQkq	Colle Sistemi	Colle Sistemi, Rhamphorhynchus Varyantı
rnb1k1nr/pp1pppbp/6p1/q1p5/2BPP3/2N2N2/PPP2PPP/R1BQK2R b KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Sicilian, Siroccopteryx
rnb1k1nr/pp1pppbp/6p1/q1p5/2PPP3/5N2/PP3PPP/RNBQKB1R w KQkq	Modern Savunma	Modern Savunma, Semi-Averbakh Varyantı, Pterodactyl Varyantı
rnb1k1nr/pp1pppbp/6p1/q1p5/3P4/3BPN2/PPP2PPP/RNBQK2R w KQkq	Colle Sistemi	Colle Sistemi, Pterodactyl Varyantı
rnb1k1nr/pp1pppbp/6p1/q1p5/3P4/5NP1/PPP1PPBP/RNBQK2R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Fianchetto, Queen Pterodactyl
rnb1k1nr/pp1pppbp/6p1/q1p5/3PP3/2N1BN2/PPP2PPP/R2QKB1R b KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Sicilian, Anhanguera
rnb1k1nr/pp1pppbp/6p1/q1p5/3PP3/2N2N2/PPP2PPP/R1BQKB1R w KQkq	Modern Savunma	Modern Savunma, Pterodactyl Varyantı
rnb1k1nr/pp1pppbp/6p1/q1p5/3PP3/2N2N2/PPPB1PPP/R2QKB1R b KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Sicilian, Unpin
rnb1k1nr/pp1pppbp/6p1/q1p5/3PP3/2P2N2/PP3PPP/RNBQKB1R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Western, Pterodactyl
rnb1k1nr/pp1pppbp/6p1/q1p5/3PP3/4BN2/PPP2PPP/RN1QKB1R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Western, Anhanguera
rnb1k1nr/pp1pppbp/6p1/q1p5/3PP3/5NP1/PPP2P1P/RNBQKB1R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Fianchetto, King Pterodactyl
rnb1k1nr/pp1pppbp/6p1/q1p5/3PPP2/2P5/PP4PP/RNBQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Austrian, Pteranodon
rnb1k1nr/pp1pppbp/6p1/q1p5/3PPP2/5N2/PPP3PP/RNBQKB1R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Austrian, Austriadactylus Western
rnb1k1nr/pp1pppbp/6p1/q1p5/4PP2/2N2N2/PPPP2PP/R1BQKB1R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Austrian, Grand Prix Pterodactyl
rnb1k1nr/pp1pppbp/6p1/q1pP4/2P1P3/8/PP3PPP/RNBQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Central, Benoni Pterodactyl
rnb1k1nr/pp1pppbp/6p1/q1pP4/2P5/2N5/PP2PPPP/R1BQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Fianchetto, Queen Benoni Pterodactyl
rnb1k1nr/pp1pppbp/6p1/q1pP4/4P3/2N2N2/PPP2PPP/R1BQKB1R b KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Sicilian, Benoni Gambiti
rnb1k1nr/pp1pppbp/6p1/q1pP4/4P3/2N5/PPP2PPP/R1BQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Eastern, Benoni Pterodactyl
rnb1k1nr/pp1pppbp/6p1/q7/2BNP3/8/PPP2PPP/RNBQK2R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Western, Siroccopteryx
rnb1k1nr/pp1pppbp/6p1/q7/3N4/3BP3/PPP2PPP/RNBQK2R w KQkq	Colle Sistemi	Colle Sistemi, Siroccopteryx Varyantı
rnb1k1nr/pp1pppbp/6p1/q7/3P1B2/5N2/PP2PPPP/RN1QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Londra Sistemi, Pterodactyl Varyantı
rnb1k1nr/pp2pp1p/3p2p1/q1pP4/2P1P3/2P5/P4PPP/R1BQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Central, Benoni Beefeater Pterodactyl
rnb1k1nr/pp2ppbp/2pp2p1/6B1/3PP3/2N2N2/PqPQ1PPP/R3KB1R w KQkq	Modern Savunma	Modern Savunma, İki At Varyantı, Suttles Varyantı, Tal Gambiti
rnb1k1nr/pp2ppbp/3p2p1/q1P5/2P1P3/2N5/PP3PPP/R1BQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Central, Quetzalcoatlus Gambiti
rnb1k1nr/pp2ppbp/3p2p1/q1P5/2P1P3/5N2/PP3PPP/RNBQKB1R w KQkq	Modern Savunma	Modern Savunma, Semi-Averbakh Varyantı, Pterodactyl Varyantı (kabul)
rnb1k1nr/pp2ppbp/3p2p1/q1p5/2PPP3/2N1B3/PP3PPP/R2QKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Central, Anhanguera
rnb1k1nr/pp2ppbp/3p2p1/q1p5/2PPP3/2N2N2/PP3PPP/R1BQKB1R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması
rnb1k1nr/pp2ppbp/3p2p1/q1p5/2PPP3/2N5/PP2NPPP/R1BQKB1R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Central, Bogolubovia
rnb1k1nr/pp2ppbp/3p2p1/q1p5/2PPP3/5N2/PP2BPPP/RNBQK2R w KQkq	Modern Savunma	Modern Savunma, Semi-Averbakh Varyantı, Pterodactyl Varyantı (ret)
rnb1k1nr/pp2ppbp/3p2p1/q1p5/3PP3/2N2N2/PPP1BPPP/R1BQK2R w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Sicilian, Quetzalcoatlus
rnb1k1nr/pp2ppbp/3p2p1/q1pP4/2P1P3/2N5/PP3PPP/R1BQKBNR w KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Central, Benoni Quetzalcoatlus
rnb1k1nr/pp3ppp/4p3/2B5/2P5/8/PP2BPqP/R2QK1NR w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Marshall Gambiti, Tolush Varyantı
rnb1k1nr/pp3ppp/4p3/2pq4/1b1P4/2NB4/PPPB1PPP/R2QK1NR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Kondratiyev Varyantı
rnb1k1nr/pp3ppp/4p3/q1ppP3/3P4/P1P5/2P2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Portisch-Hook Varyantı
rnb1k1nr/ppp2pbp/3p4/4P1p1/2BP1p1q/2N5/PPP3PP/R1BQ1KNR b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Grimm Atağı
rnb1k1nr/ppp2ppp/3b4/3B4/4Pp1q/8/PPPP2PP/RNBQ1KNR w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Boren-Svenonius Varyantı
rnb1k1nr/ppp2ppp/4p3/8/1b1qp1Q1/2N5/PPPB1PPP/R3KBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Fingerslip Varyantı, Kunin Double Gambiti
rnb1k1nr/pppp1pbp/8/6p1/2B1P2q/2N2Qp1/PPPP3P/R1B2KNR b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Fraser Varyantı
rnb1k1nr/pppp1pbp/8/6p1/2B1Pp1q/2N3P1/PPPP3P/R1BQ1KNR b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, McDonnell Atağı
rnb1k1nr/pppp1ppp/8/2b1p1q1/2B1P3/2P5/PP1P1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, del Rio Varyantı
rnb1k1nr/pppp1ppp/8/2b5/2B1Pp1q/8/PPPP2PP/RNBQ1KNR w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Greco Varyantı
rnb1k1nr/pppp1ppp/8/2bPp3/4P2q/8/PPP2PPP/RNBQKBNR w KQkq	Reddedilen Englund Gambiti	Reddedilen Englund Gambiti, Diemer Counterattack
rnb1k1nr/pppp1ppp/8/4p3/1bB1Pq2/2N2N2/PPPP2PP/R1BQK2R b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Norwalde Varyantı, Bücker Gambiti
rnb1k1nr/ppppqppp/1b1P4/4p3/2B1P3/2P2N2/PP3PPP/RNBQK2R b KQkq	İtalyan Açılışı	İtalyan Açılışı, Klasik Varyant, Eisinger Varyantı
rnb1k1nr/pppq1ppp/4p3/3pP3/1b1P4/2N5/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Petrosian Varyantı
rnb1k1nr/ppq2ppp/4p3/2ppP3/3P4/P1P5/2P2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Klasik Varyant
rnb1k1r1/ppq1np1Q/4p3/3pP3/3p4/P1P5/2P1NPPP/R1B1KB1R b KQq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Poisoned Pawn Varyantı, Ana Devam Yolu
rnb1k1r1/ppq1np1Q/4p3/3pP3/3p4/P1P5/2P2PPP/R1BK1BNR b q	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Poisoned Pawn Varyantı, Paoli Varyantı
rnb1k2r/1pq1bpp1/p2ppn1p/8/3NPP1B/2N2Q2/PPP3PP/R3KB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Browne Varyantı
rnb1k2r/1pq1bppp/p2ppn2/6B1/3NPP2/2N2Q2/PPP3PP/R3KB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Traditional Devam Yolu
rnb1k2r/2q1bp1p/p2p1n2/1ppPp1p1/4P3/2P2N1P/PPBN1PP1/R1BQR1K1 w kq	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Leonhardt Varyantı
rnb1k2r/pp1pppbp/5np1/q1p5/2PP4/5NP1/PP2PPBP/RNBQK2R w KQkq	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Pterodactyl Varyantı
rnb1k2r/pp3ppp/4p3/q7/1b1PP3/5N2/P2B1PPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, San Sebastian Varyantı
rnb1k2r/ppp1qppp/5n2/3P4/1bBp4/2P2N2/PP3PPP/RNBQK2R w KQkq	Fil Açılışı	Fil Açılışı, Urusov Gambiti, Panov Varyantı
rnb1k2r/ppp2p1p/4pp2/q7/1b1P4/2N5/PPPQ1PPP/R3KBNR w KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Bogoljubow Varyantı
rnb1k2r/ppp2ppp/5n2/4pq2/1b1P4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Belyavsky Gambiti
rnb1k2r/ppp2ppp/8/3q4/4nP2/8/PPPNQbPP/RNBK1B1R b kq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Alapin Varyantı
rnb1k2r/pppn1ppp/4p3/3pP1q1/3P4/2N5/PPP2PP1/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Alekhine-Chatard Atağı, Albin-Chatard Gambiti
rnb1k2r/pppnqppp/4p3/1N1pP3/3P4/8/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Alapin Varyantı
rnb1k2r/pppnqppp/4p3/3pP3/3P1P2/2N5/PPP3PP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Steinitz Varyantı
rnb1k2r/pppnqppp/4p3/3pP3/3P2Q1/2N5/PPP2PPP/R3KBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Pollock Varyantı
rnb1k2r/pppnqppp/4p3/3pP3/3P4/2N5/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant
rnb1k2r/pppnqppp/4p3/3pP3/3P4/2N5/PPPQ1PPP/R3KBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Rubinstein Varyantı
rnb1k2r/pppnqppp/4p3/3pP3/3P4/2NB4/PPP2PPP/R2QK1NR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Tarrasch Varyantı
rnb1k2r/ppppnpbp/8/6p1/2BPPp1q/2N3P1/PPP4P/R1BQ1KNR b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, McDonnell Atağı
rnb1k2r/ppppnpbp/8/6p1/2BPPp1q/2N5/PPP3PP/R1BQ1KNR w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Klasik Savunma
rnb1k2r/ppppqppp/4pn2/8/1bPP4/5N2/PP1BPPPP/RN1QKB1R w KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması, Nimzowitsch Varyantı
rnb1k2r/ppq1nppp/4p3/2ppP3/3P2Q1/P1P5/2P2PPP/R1B1KBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Poisoned Pawn Varyantı
rnb1k2r/ppq1nppp/4p3/2ppP3/3P2Q1/P1PB4/2P2PPP/R1B1K1NR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Poisoned Pawn Varyantı (ret)
rnb1k2r/ppq1nppp/4p3/2ppP3/3P3P/P1P2N2/2P2PP1/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
rnb1k2r/ppq1nppp/4p3/2ppP3/3P3P/P1P5/2P2PP1/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı, h4 ile
rnb1k2r/ppq1nppp/4p3/2ppP3/3P4/P1P2N2/2P2PPP/R1BQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
rnb1k2r/ppq1nppp/4p3/2ppP3/3P4/P1PB4/2P2PPP/R1BQK1NR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı, Bd3 ile
rnb1k2r/ppq1nppp/4p3/2ppP3/P2P4/2P5/2P2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı, Smyslov Varyantı
rnb1kb1N/ppp1q1pp/5n2/3p4/2B1p3/8/PPPP1PPP/RNBQK2R w KQq	Leton Gambiti	Leton Gambiti, Corkscrew Gambiti
rnb1kb1N/ppp3pp/5n2/3p4/2B1p3/8/PPPP1PqP/RNBQKR2 w Qq	Leton Gambiti	Leton Gambiti, Behting Varyantı
rnb1kb1r/1p3ppp/p2ppn2/6B1/3NPP2/q1N5/P1PQ2PP/1R2KB1R w Kkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Poisoned Pawn (kabul)
rnb1kb1r/1p3ppp/pq1ppn2/6B1/3NPP2/2N5/PPP3PP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Poisoned Pawn Varyantı
rnb1kb1r/1pp1pppp/p2q1n2/8/3P4/2N2N2/PPP2PPP/R1BQKB1R w KQkq	İskandinav Savunması	İskandinav Savunması, Bronstein Varyantı
rnb1kb1r/1pq2ppp/p2ppn2/8/3NP3/2N5/PPP1BPPP/R1BQ1RK1 w kq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Klasik Varyant
rnb1kb1r/2q2ppp/p3pn2/1p2P1B1/3N4/2N5/PPP1Q1PP/R3KB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Polugaevsky Varyantı, Simagin Devam Yolu
rnb1kb1r/pp1p1ppp/1q2pn2/8/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Gaw-Paw Varyantı
rnb1kb1r/pp1ppppp/1q3n2/2pP2B1/8/2N5/PPP1PPPP/R2QKBNR b KQkq	Trompowsky Atağı	Trompowsky Atağı, Poisoned Pawn Varyantı
rnb1kb1r/pp1ppppp/5n2/q1pP4/8/2N5/PPP1PPPP/R1BQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Woozle
rnb1kb1r/pp2pppp/1q3n2/2pp4/3P1B2/2N1PN2/PPP2PPP/R2QKB1R b KQkq	Londra Sistemi	Londra Sistemi, Poisoned Pawn Varyantı
rnb1kb1r/pp2pppp/1qp2n2/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Süchting Varyantı
rnb1kb1r/pp2pppp/2p5/q2p4/3PP2B/2P5/PP1Q1PPP/R3KBNR b KQkq	Trompowsky Atağı	Trompowsky Atağı, Edge Varyantı, Hergert Gambiti
rnb1kb1r/pp2pppp/8/q1PP4/4n3/8/PP3PPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Austrian Savunması, Haberditz Varyantı
rnb1kb1r/pp3pp1/2p1pq1p/3p4/2PP4/1QN2N2/PP2PPPP/R3KB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Hastings Varyantı
rnb1kb1r/pp3pp1/2p1pq1p/3p4/2PP4/2N2N2/PP2PPPP/R2QKB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Moscow Varyantı
rnb1kb1r/pp3ppp/1q2pn2/2pP2B1/3P4/2N5/PP2PPPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Pseudo-Tarrasch Varyantı, Canal Varyantı
rnb1kb1r/pp3ppp/1q2pn2/2pp2B1/3P4/2P1PN2/PP3PPP/RN1QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı, Breyer Varyantı
rnb1kb1r/pp3ppp/4pn2/2pq4/3P4/2P2N2/PP3PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Gecikmiş Alapin Varyantı
rnb1kb1r/ppp1pppp/3q1n2/8/3P4/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Holwell Savunması
rnb1kb1r/ppp1pppp/5n2/q7/3P4/2N5/PPP2PPP/R1BQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Ana Devam Yolu, Mieses Varyantı
rnb1kb1r/ppp2p1p/3p3n/4N3/2BPPppq/8/PPP3PP/RNBQ1K1R w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Salvio Gambiti, Anderssen Counterattack
rnb1kb1r/ppp2ppp/8/3NP2q/8/3P1Nn1/PPP4P/R1BQKB1R b KQkq	Viyana Açılışı	Viyana Açılışı, Viyana Gambiti, Wurzburger Tuzağı
rnb1kb1r/ppp3pp/8/3q1p2/4nPP1/8/PPPNQ2P/R1B1KBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Charousek Varyantı
rnb1kb1r/pppp1p1p/5n2/4N3/2B1Pppq/8/PPPP2PP/RNBQ1K1R w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Salvio Gambiti, Santa Maria Savunması
rnb1kb1r/pppp1p1p/7n/4N3/2B1Pppq/8/PPPP2PP/RNBQ1K1R w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Salvio Gambiti, Silberschmidt Savunması
rnb1kb1r/pppp1p1p/7n/4N3/2BPP1pq/5p2/PPP3PP/RNBQ1K1R w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Silberschmidt Gambiti
rnb1kb1r/pppp1ppp/5n2/8/2B1Pp1q/8/PPPP2PP/RNBQ1KNR w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, First Jaenisch Varyantı
rnb1kb1r/ppppqppp/8/4N3/4n3/8/PPPPQPPP/RNB1KB1R w KQkq	Petrov Savunması	Petrov Savunması, Damiano Varyantı, Kholmov Gambiti
rnb1kb1r/ppq1p1pp/2pp1n2/5p2/2PP4/2N3P1/PP2PPBP/R1BQK1NR w KQkq	Hollanda Savunması	Hollanda Savunması, Hort-Antoshin Sistemi
rnb1kbnQ/ppppq2p/6p1/8/4P3/8/PPPP1PPP/RNB1KB1R b KQq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Damiano Savunması, Damiano Gambiti
rnb1kbnr/3p1ppp/pq2p3/1p6/4P3/2NB1N2/PPP2PPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Wing Atağı, Spraggett Atağı
rnb1kbnr/p1pp1ppp/8/1p6/2B1Pp1q/8/PPPP2PP/RNBQ1KNR w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Bryan Karşı Gambiti
rnb1kbnr/pp1p1ppp/1q2p3/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kveinis Varyantı
rnb1kbnr/pp1ppppp/8/q1p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Mongoose Varyantı
rnb1kbnr/pp1ppppp/8/q7/3pP3/2P5/PP3PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Reddedilen Smith-Morra Gambiti, Wing Dizilişi
rnb1kbnr/pp2pp1p/6p1/2pq4/3P4/2P2N2/PP3PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Barmen Savunması
rnb1kbnr/pp2ppp1/1qp4p/3p4/3P3B/5N2/PPP1PPPP/RN1QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Levitsky Atağı, Euwe Varyantı, Modern Devam Yolu
rnb1kbnr/pp2pppp/1qp5/3p4/3PP3/8/PPPN1PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Edinburgh Varyantı
rnb1kbnr/pp2pppp/2p5/8/4P3/5N2/PPP2PPP/RNBK1B1R b kq	Caro-Kann Savunması	Caro-Kann Savunması, Endgame Varyantı
rnb1kbnr/pp2pppp/2pq4/8/3P4/2N5/PPP2PPP/R1BQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Schiller-Pytel Varyantı
rnb1kbnr/pp2pppp/8/2pq4/8/2P5/PP1P1PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Barmen Savunması
rnb1kbnr/pp2pppp/8/3q4/1p6/P7/1BPP1PPP/RN1QKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti, Marienbad Varyantı
rnb1kbnr/pp2pppp/8/3q4/8/8/PP1P1PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Hızlandırılmış Panov Atağı, Pseudo-Scandinavian
rnb1kbnr/pp3ppp/4p3/2pq4/3P4/8/PPPN1PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Chistyakov Savunması
rnb1kbnr/pp3ppp/4q3/4p3/1pP5/P2B1N2/3P1PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti, Nanu Gambiti
rnb1kbnr/ppp1pppp/3q4/3p4/1P6/8/PBPPPPPP/RN1QKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, German Savunması
rnb1kbnr/ppp1pppp/3q4/8/8/2N5/PPPP1PPP/R1BQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Gubinsky-Melts Savunması
rnb1kbnr/ppp1pppp/8/3q4/8/8/PPPP1PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Mieses-Kotrč Varyantı
rnb1kbnr/ppp1pppp/8/q7/1P6/2N5/P1PP1PPP/R1BQKBNR b KQkq	İskandinav Savunması	İskandinav Savunması, Ana Devam Yolu, Leonhardt Gambiti
rnb1kbnr/ppp1pppp/8/q7/8/2N5/PP1PPPPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Scandinavian Savunması, Malvinas Varyantı
rnb1kbnr/ppp1pppp/8/q7/8/2N5/PPPP1PPP/R1BQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Ana Devam Yolu
rnb1kbnr/ppp1q1pp/5p2/3p4/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Damiano Savunması, Damiano Gambiti, Chigorin Gambiti
rnb1kbnr/ppp1qppp/8/8/2Bp4/1Q2P3/PP1N1PPP/R1B1K1NR b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Old Varyantı, Novikov Gambiti
rnb1kbnr/ppp1qppp/8/8/2Bp4/1Q2P3/PP3PPP/RNB2KNR b kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Old Varyantı, Korchnoi Gambiti
rnb1kbnr/ppp1qppp/8/8/2Bp4/1Q2PN2/PP3PPP/RNB1K2R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Old Varyantı, Christensen Gambiti
rnb1kbnr/ppp1qppp/8/8/2Bp4/PQ2P3/1P3PPP/RNB1K1NR b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Old Varyantı, Billinger Gambiti
rnb1kbnr/ppp2p1p/8/3B2p1/4Pp1q/6P1/PPPP3P/RNBQ1KNR b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Chigorin Atağı
rnb1kbnr/ppp2ppp/3p4/8/2B1Pp1q/8/PPPP2PP/RNBQ1KNR w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Cozio Varyantı
rnb1kbnr/ppp2ppp/4p3/3q4/3PN3/8/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Rubinstein Varyantı, Maric Varyantı
rnb1kbnr/ppp2ppp/8/4N1q1/2B1p3/8/PPPP1PPP/RNBQK2R w KQkq	Elephant Gambiti	Elephant Gambiti, Wasp Varyantı
rnb1kbnr/ppp2ppp/8/q3p3/3P4/2N2N2/PPP2PPP/R1BQKB1R b KQkq	İskandinav Savunması	İskandinav Savunması, Anderssen Counterattack, Goteborg Sistemi
rnb1kbnr/ppp2ppp/8/q3p3/3P4/2N5/PPP2PPP/R1BQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Anderssen Counterattack
rnb1kbnr/ppp3pp/3p1q2/5p2/2NPP3/8/PPP2PPP/RNBQKB1R b KQkq	Kabul Edilen Leton Gambiti	Kabul Edilen Leton Gambiti, Bilguer Varyantı
rnb1kbnr/ppp3pp/3p1q2/8/2NPp3/8/PPP1BPPP/RNBQK2R b KQkq	Kabul Edilen Leton Gambiti	Kabul Edilen Leton Gambiti, Bronstein Atağı
rnb1kbnr/ppp3pp/3p1q2/8/3Pp3/4N3/PPP2PPP/RNBQKB1R b KQkq	Kabul Edilen Leton Gambiti	Kabul Edilen Leton Gambiti, Nimzowitsch Atağı
rnb1kbnr/ppp4p/3p1qp1/8/2NPp3/8/PPP1QPPP/RNB1KB1R b KQkq	Kabul Edilen Leton Gambiti	Kabul Edilen Leton Gambiti, Bronstein Gambiti
rnb1kbnr/pppp1B1p/8/4q3/5p2/5Q2/PPPP2PP/RNB2RK1 b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Double Muzio Gambiti
rnb1kbnr/pppp1p1p/5q2/8/2B1Pp2/2N2Q2/PPPP2PP/R1B2RK1 b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Double Muzio Gambiti, Bello Gambiti
rnb1kbnr/pppp1p1p/5q2/8/2B1Pp2/5Q2/PPPP2PP/RNB2RK1 w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Muzio Gambiti, Sarratt Savunması
rnb1kbnr/pppp1p1p/8/3N4/2q1Pp2/5Q2/PPPP2PP/R1B2R1K b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Double Muzio Gambiti, Baldwin Gambiti
rnb1kbnr/pppp1p1p/8/4N3/2B1P1pq/5p2/PPPP2PP/RNBQ1K1R w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Salvio Gambiti, Cochrane Gambiti
rnb1kbnr/pppp1p1p/8/4N3/3PPppq/6P1/PPP4P/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Rosentreter Gambiti, Bird Gambiti
rnb1kbnr/pppp1p1p/8/6p1/2B1Pp1q/5Q2/PPPP2PP/RNB2KNR b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Klasik Savunma, Cozio Atağı
rnb1kbnr/pppp1p1p/8/6p1/2B1Pp1q/8/PPPP2PP/RNBQ1KNR w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Lopez Varyantı
rnb1kbnr/pppp1ppp/5q2/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, McConnell Savunması
rnb1kbnr/pppp1ppp/5q2/4p3/4PP2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Norwalde Varyantı
rnb1kbnr/pppp1ppp/6q1/4p3/2B1P3/5N2/PPPP1PPP/RNBQ1RK1 b kq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, La Bourdonnais Gambiti
rnb1kbnr/pppp1ppp/8/4P3/7q/8/PPP1PPPP/RNBQKBNR w KQkq	Englund Gambiti	Englund Gambiti, Mosquito Gambiti
rnb1kbnr/pppp1ppp/8/4p3/3PPq2/2N5/PPP3PP/R1BQKBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Norwalde Varyantı, Schubert Varyantı
rnb1kbnr/pppp1ppp/8/4p3/4PP1q/6P1/PPPP3P/RNBQKBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Keene Savunması
rnb1kbnr/pppp1ppp/8/4p3/4PP1q/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Keene Savunması
rnb1kbnr/pppp1ppp/8/4p3/6Pq/5P2/PPPPP2P/RNBQKBNR w KQkq	Barnes Açılışı	Barnes Açılışı, Fool Mate
rnb1kbnr/pppp2pp/5q2/4Np2/3PP3/8/PPP2PPP/RNBQKB1R b KQkq	Kabul Edilen Leton Gambiti	Kabul Edilen Leton Gambiti, Ana Devam Yolu
rnb1kbnr/pppp2pp/5q2/5p2/2N1P3/8/PPPP1PPP/RNBQKB1R b KQkq	Kabul Edilen Leton Gambiti	Kabul Edilen Leton Gambiti, Foltys-Leonhardt Varyantı
rnb1kbnr/pppp2pp/5q2/8/2N1p3/2N5/PPPP1PPP/R1BQKB1R b KQkq	Kabul Edilen Leton Gambiti	Kabul Edilen Leton Gambiti, Leonhardt Varyantı
rnb1kbnr/pppp2pp/5q2/8/2N1p3/3P4/PPP2PPP/RNBQKB1R b KQkq	Kabul Edilen Leton Gambiti	Kabul Edilen Leton Gambiti, Foltys Varyantı
rnb1kbnr/pppp2pp/8/4N3/2BPp3/8/PPP2PqP/RNBQK2R w KQkq	Leton Gambiti	Leton Gambiti, Mayet Atağı, Poisoned Pawn Varyantı
rnb1kbnr/pppp2pp/8/4pP2/5P1q/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Panteldakis Karşı Gambiti, Greco Varyantı
rnb1kbnr/ppppq1pp/8/4Np2/4P3/8/PPPP1PPP/RNBQKB1R w KQkq	Leton Gambiti	Leton Gambiti, Greco Varyantı
rnb1kbnr/ppppq1pp/8/4pp2/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Gunderam Savunması, Gunderam Gambiti
rnb1kbnr/ppppq2p/6P1/7Q/5p2/8/PPPP2PP/RNBK1BNR b kq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Panteldakis Karşı Gambiti, Pawn Sacrifice Devam Yolu
rnb1kbnr/ppppq2p/8/4Np2/2BPPppP/8/PPP3P1/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky, Salvio Savunması, Cozio Varyantı
rnb1kbnr/ppppqp1p/8/4N3/4PppP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Rosenthal Savunması
rnb1kbnr/ppppqp1p/8/8/2B1Pp2/5Q2/PPPP2PP/RNB2RK1 w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kabul Edilen Muzio Gambiti, From Savunması
rnb1kbnr/ppppqp1p/8/8/2B1Ppp1/5N2/PPPP2PP/RNBQ1RK1 w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Muzio Gambiti, Kling ve Horwitz Counterattack
rnb1kbnr/ppppqppp/8/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Gunderam Savunması	Gunderam Savunması
rnb1kbnr/ppppqppp/8/4p3/4PP2/6P1/PPPP3P/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Keene Savunması
rnb1kbnr/ppppqppp/8/8/2B1P3/8/PB3PPP/RN1QK1NR w KQkq	Kabul Edilen Danimarka Gambiti	Kabul Edilen Danimarka Gambiti, Chigorin Savunması
rnb1kbnr/ppqppppp/8/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Quinteros Varyantı
rnb1qrk1/pp2b1pp/2p1pn2/3p1pB1/2PP4/2N2NP1/PPQ1PPBP/R4RK1 b -	Hollanda Savunması	Hollanda Savunması, Stonewall Varyantı, Chekhover Varyantı
rnb1qrk1/ppp1b1pp/3ppn2/5p2/2PP4/1PN2NP1/P3PPBP/R1BQ1RK1 b -	Hollanda Savunması	Hollanda Savunması, Klasik Varyant, Ilyin-Zhenevsky Varyantı, Modern Ana Devam Yolu
rnb1qrk1/ppp1b1pp/3ppn2/5p2/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Hollanda Savunması	Hollanda Savunması, Klasik Varyant, Ilyin-Zhenevsky Varyantı
rnb1qrk1/ppp1b1pp/3ppn2/5p2/2PP4/2N2NP1/PP2PPBP/R1BQR1K1 b -	Hollanda Savunması	Hollanda Savunması, Klasik Varyant, Ilyin-Zhenevsky Varyantı, Winter Varyantı
rnb1qrk1/ppp1b1pp/3ppn2/5p2/2PP4/2N2NP1/PPQ1PPBP/R1B2RK1 b -	Hollanda Savunması	Hollanda Savunması, Klasik Varyant, Ilyin-Zhenevsky Varyantı, Alatortsev-Lisitsyn Devam Yolu
rnb2bnr/pppp1k1p/5q2/8/4P3/2N1pQ2/PPP3PP/R4RK1 w -	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Double Muzio Gambiti, Young Gambiti
rnb2bnr/pppp1k1p/5q2/8/4Pp2/2N1BQ2/PPP3PP/R4RK1 b -	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Lolli Gambiti, Young Varyantı
rnb2rk1/p1pqppbp/1p4p1/8/2BPP3/2P5/P3NPPP/R1BQ1RK1 w -	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Larsen Varyantı
rnb2rk1/pp2ppbp/1qpp1np1/8/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Benjamin Savunması
rnb2rk1/pp2ppbp/2pp1np1/q7/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Kavalek Savunması
rnb2rk1/pp2ppbp/5np1/q1Pp4/2P2B2/2N1P3/PP3PPP/2RQKBNR w K	Grünfeld Savunması	Grünfeld Savunması, Brinckmann Atağı, Reshevsky Gambiti
rnb2rk1/pp2qppp/4pn2/2p5/1bBP4/2N1PN2/PP3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Gligoric Sistemi, Smyslov Varyantı
rnb2rk1/ppB1ppbp/6p1/3q4/3P4/4P3/PP3PPP/R2QKBNR b KQ	Grünfeld Savunması	Grünfeld Savunması, Brinckmann Atağı, Kabul Edilen Grünfeld Gambiti
rnb2rk1/ppp1qpp1/4p2p/3P4/3P4/2P1PN2/P4PPP/R2QKB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Lasker Savunması, Ana Devam Yolu
rnb2rk1/ppp1qpp1/4p2p/3p4/2PPn3/2N1PN2/PPQ2PPP/R3KB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Lasker Savunması, Teichmann Varyantı
rnb2rk1/ppp2pbp/3p2p1/3Pp3/2P1P2Q/2N1nP2/PP2K2P/R5NR b -	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Bronstein Savunması
rnb2rk1/ppp2pbp/3p2p1/3Pp3/2n1P2Q/2N2P2/PP2K2P/R5NR w -	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Ortodoks Varyantı, Bronstein Varyantı
rnb2rk1/ppp2pp1/3q3p/3p4/3P4/1QP1PN2/P4PPP/R3KB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Lasker Savunması, Bernstein Varyantı
rnb2rk1/pppqppbp/6p1/8/2BPP3/2P5/P3NPPP/R1BQK2R w KQ	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Larsen Varyantı
rnbQkb1r/pp3ppp/5n2/8/4p3/2N2N2/PP3PPP/R1B1KB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Endgame Varyantı
rnbk1bnr/pppp2pp/8/8/2B1pp1q/2N5/PPPPQ1PP/R1BK2NR w -	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Lopez-Gianutio Karşı Gambiti, Hein Varyantı
rnbq1b1r/ppp2kpp/3p1n2/8/2B1P3/8/PPPP1PPP/RNBQK2R b KQ	Petrov Savunması	Petrov Savunması, Cochrane Gambiti, Bishop Check Devam Yolu
rnbq1b1r/ppp2kpp/3p1n2/8/3PP3/8/PPP2PPP/RNBQKB1R b KQ	Petrov Savunması	Petrov Savunması, Cochrane Gambiti, Center Varyantı
rnbq1bnr/ppp3k1/7p/3B4/3PPppP/8/PPP3P1/RNBQK2R b KQ	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Allgaier, Urusov Atağı
rnbq1bnr/ppp3k1/7p/4B3/2BPp1pP/8/PPP3P1/RN1QK2R b KQ	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Allgaier, Cook Varyantı
rnbq1bnr/pppp1k2/7p/8/2B1PppP/8/PPPP2P1/RNBQK2R b KQ	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Allgaier Gambiti, Urusov Atağı
rnbq1bnr/pppp1k2/7p/8/3PPppP/8/PPP3P1/RNBQKB1R b KQ	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Allgaier Gambiti, Thorold Atağı
rnbq1bnr/pppp1k2/7p/8/4PppP/2N5/PPPP2P1/R1BQKB1R b KQ	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Allgaier, Blackburne Gambiti
rnbq1bnr/ppppk1pp/8/5P1Q/5p2/8/PPPP2PP/RNB1KBNR w KQ	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Panteldakis Karşı Gambiti, Shirazi Devam Yolu
rnbq1bnr/pppppkpp/5p2/8/3PP3/8/PPP2PPP/RNBQKBNR w KQ	Fried Fox Savunması	Fried Fox Savunması
rnbq1k1r/pp2nppp/4p3/2ppP3/3P2Q1/P1P5/2P2PPP/R1B1KBNR w KQ	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Eingorn Varyantı
rnbq1k1r/ppp2pp1/4p2p/3pP3/3Pn1Q1/2P5/P1P2PPP/R1B1KBNR b KQ	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Duras Varyantı
rnbq1rk1/1p2bppp/p2p1n2/4p3/4P3/1NN5/PPP1BPPP/R1BQ1RK1 w -	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Opocensky Varyantı, Traditional Devam Yolu
rnbq1rk1/1p2bppp/p3pn2/2p5/P1BP4/2N1PN2/1P3PPP/R1BQ1RK1 w -	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Rubinstein Varyantı
rnbq1rk1/1p2ppbp/p1pp1np1/8/2PPP3/2NBBP2/PP4PP/R2QK1NR w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Byrne Savunması
rnbq1rk1/1p3pbp/p1pp1np1/4p3/2P1P3/2NP2P1/PP2NPBP/R1BQ1RK1 w -	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Botvinnik Sistemi, Prickly Pawn Pass Sistemi
rnbq1rk1/1p3pbp/p2p1np1/2pP4/P3P3/2N2N2/1P2BPPP/R1BQ1RK1 b -	Benoni Savunması	Benoni Savunması, Klasik Varyant, Full Devam Yolu
rnbq1rk1/1pp1b1pp/3ppn2/p4p2/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Hollanda Savunması	Hollanda Savunması, Klasik Varyant, Buenos Aires Varyantı
rnbq1rk1/1pp1ppbp/p2p1np1/6B1/2PPP3/2N5/PP2BPPP/R2QK1NR w KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Spanish Savunması
rnbq1rk1/1pp1ppbp/p4np1/8/2QPP3/2N2N2/PP3PPP/R1B1KB1R w KQ	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Macar Varyantı
rnbq1rk1/1pp2pbp/3p1np1/p2Pp3/2P1P3/2N2N2/PP2BPPP/R1BQK2R w KQ	Şah Hint Savunması	Şah Hint Savunması, Petrosian Varyantı, Stein Savunması
rnbq1rk1/1pp2pbp/3p1np1/p3p3/2PPP3/2N2N2/PP2BPPP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Ukrainian Savunması
rnbq1rk1/2p1bppp/p2p1n2/1p2p3/3PP3/1BP2N1P/PP3PP1/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Breyer
rnbq1rk1/2p1bppp/p2p1n2/1p2p3/4P3/1BP2N1P/PP1P1PP1/RNBQR1K1 w -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Breyer Savunması
rnbq1rk1/2p1bppp/p2p1n2/1p2p3/4P3/1BPP1N1P/PP3PP1/RNBQR1K1 b -	İspanyol Açılışı	İspanyol Açılışı, Kapalı, Breyer Savunması, Quiet Varyantı
rnbq1rk1/p1p1bpp1/1p2p2p/3n4/3P3B/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tartakower Savunması, Makogonov Değişim Varyantı
rnbq1rk1/p1p1bpp1/1p2pn1p/3p4/2PP3B/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tartakower Savunması
rnbq1rk1/p1p1bpp1/1p3n1p/3p4/3P3B/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tartakower Savunması, Değişim Varyantı
rnbq1rk1/p1p1bppp/1p2pn2/3p4/2PP1B2/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Harrwitz Atağı, Fianchetto Savunması
rnbq1rk1/p1p1bppp/1p2pn2/3p4/2PP4/1P1BPN2/P4PPP/RNBQK2R w KQ	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rnbq1rk1/p1p1bppp/1p2pn2/3p4/2PP4/1PN1PN2/P4PPP/R1BQKB1R w KQ	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rnbq1rk1/p1p1ppbp/1p1p1np1/8/2PPP3/2N1BP2/PP4PP/R2QKBNR w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Double Fianchetto
rnbq1rk1/p1p1ppbp/1p3np1/8/2QPP3/2N2N2/PP3PPP/R1B1KB1R w KQ	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Levenfish Varyantı
rnbq1rk1/p1p1ppbp/1p4p1/8/2BPP3/2P5/P3NPPP/R1BQK2R w KQ	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Simagin Lesser Varyantı
rnbq1rk1/p1p2ppp/1p2pn2/3p4/1bPP4/2NBPN2/PP3PPP/R1BQK2R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Schlechter Savunması
rnbq1rk1/p1pp1ppp/1p2pn2/8/2PP4/P1Q5/1P2PPPP/R1B1KBNR w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Keres Savunması
rnbq1rk1/p1pp1ppp/4pn2/1p6/2PP4/P1Q5/1P2PPPP/R1B1KBNR w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Vitolins-Adorjan Gambiti
rnbq1rk1/p2p1ppp/1p2pn2/2b5/2P5/P1N2N2/1PQ1PPPP/R1B1KB1R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Berlin Varyantı, Macieja Sistemi
rnbq1rk1/p3bppp/1pp1pn2/3p4/2PP1B2/5NP1/PP2PPBP/RN1Q1RK1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı
rnbq1rk1/p4ppp/1p2pn2/2pp4/1bPP4/2NBPN2/PP3PPP/R1BQ1RK1 w -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Gligoric Sistemi, Keres Varyantı
rnbq1rk1/pp1p1ppp/4pn2/2P5/1b1P4/2N5/PP2NPPP/R1BQKB1R b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Rubinstein Sistemi, Rubinstein Varyantı, Sherbakov Atağı
rnbq1rk1/pp1p1ppp/4pn2/2P5/1bP5/2N5/PPQ1PPPP/R1B1KBNR w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Berlin Varyantı, Pirc Varyantı
rnbq1rk1/pp1p1ppp/4pn2/2p5/1bPP4/2N2NP1/PP2PPBP/R1BQK2R b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Romanishin Varyantı
rnbq1rk1/pp1p1ppp/4pn2/8/1bPP4/P1N5/1P2NPPP/R1BQKB1R b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Rubinstein Sistemi, Rubinstein Varyantı, Ana Devam Yolu
rnbq1rk1/pp2b1pp/2p1pn2/3p1p2/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Hollanda Savunması	Hollanda Savunması, Stonewall Varyantı
rnbq1rk1/pp2b1pp/2p1pn2/3p1p2/2PP4/BP3NP1/P3PPBP/RN1Q1RK1 b -	Hollanda Savunması	Hollanda Savunması, Stonewall Varyantı
rnbq1rk1/pp2bpp1/2p2n1p/3p4/3P3B/2NBP3/PPQ2PPP/R3K1NR b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
rnbq1rk1/pp2bppp/2p1pn2/3p4/2P5/1P3NP1/PB1PPPBP/RN1Q1RK1 b -	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Bogoljubow Varyantı, Stonewall Devam Yolu
rnbq1rk1/pp2bppp/2p1pn2/3p4/2PP1B2/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Harrwitz Atağı, Ortodoks Savunması
rnbq1rk1/pp2bppp/2p1pn2/3p4/2PP4/5NP1/PP2PPBP/RNBQ1RK1 w -	Catalan Açılışı	Catalan Açılışı, Kapalı
rnbq1rk1/pp2bppp/2p1pn2/3p4/2PP4/5NP1/PPQBPPBP/RN3RK1 b -	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
rnbq1rk1/pp2bppp/2p2n2/3p2B1/3P4/2NBP3/PPQ2PPP/R3K1NR b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
rnbq1rk1/pp2bppp/2p2n2/3p4/3P4/2NBPN2/PP3PPP/R1BQK2R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı
rnbq1rk1/pp2bppp/4pn2/2p5/2Pp4/1P2PNP1/P2P1PBP/RNBQ1RK1 w -	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Neo-Catalan (ret)
rnbq1rk1/pp2bppp/4pn2/2pp4/2P5/1P2PNP1/P2P1PBP/RNBQ1RK1 b -	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Neo-Catalan (ret)
rnbq1rk1/pp2bppp/4pn2/2pp4/2P5/1P3NP1/P2PPPBP/RNBQ1RK1 w -	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Neo-Catalan (ret)
rnbq1rk1/pp2npbp/2p3p1/3pp3/1P2P3/3P1NP1/P1PN1PBP/R1BQ1RK1 b -	Caro-Kann Savunması	Caro-Kann Savunması, Breyer Varyantı, Stein Atağı
rnbq1rk1/pp2nppp/4p3/2ppP3/3P2Q1/P1P5/2P2PPP/R1B1KBNR w KQ	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Warsaw Varyantı
rnbq1rk1/pp2p1bp/2pp1np1/5p2/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Hollanda Savunması	Hollanda Savunması, Leningrad Varyantı, Warsaw Varyantı
rnbq1rk1/pp2ppb1/3p1npp/2pP4/2P1PB2/2N2P2/PP4PP/R2QKBNR b KQ	Şah Hint Savunması	Şah Hint Savunması, Steiner Atağı
rnbq1rk1/pp2ppbp/1n1p2p1/8/2PP4/1PN1B3/P4PPP/2RQKBNR b K	Alekhine Savunması	Alekhine Savunması, Değişim Varyantı, Voronezh Varyantı
rnbq1rk1/pp2ppbp/2p2np1/3p4/2PP4/5NP1/PP2PPBP/RNBQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Klasik Varyant, Original Savunması
rnbq1rk1/pp2ppbp/2p2np1/8/2QPP3/2N2N2/PP3PPP/R1B1KB1R w KQ	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Szabo Varyantı
rnbq1rk1/pp2ppbp/2pp1np1/8/2PP4/2N1PN2/PP2BPPP/R1BQK2R w KQ	Şah Hint Savunması	Şah Hint Savunması, Semi-Classical Varyantı, Benoni Varyantı
rnbq1rk1/pp2ppbp/2pp1np1/8/3PP3/2N2N2/PPP1BPPP/R1BQ1RK1 w -	Pirc Savunması	Pirc Savunması, Klasik Varyant, Quiet Sistemi, Çek Savunması
rnbq1rk1/pp2ppbp/3p1np1/2P3B1/2P1P3/2N5/PP2BPPP/R2QK1NR b KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Benoni Savunması, Değişim Varyantı
rnbq1rk1/pp2ppbp/3p1np1/2p3B1/2PPP3/2N5/PP2BPPP/R2QK1NR w KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Benoni Savunması
rnbq1rk1/pp2ppbp/3p1np1/2p5/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Yugoslav Varyantı
rnbq1rk1/pp2ppbp/3p1np1/2p5/2PP4/2N2NP1/PP2PPBP/R1BQK2R w KQ	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Yugoslav Varyantı, Rare Devam Yolu
rnbq1rk1/pp2ppbp/3p1np1/2p5/2PP4/5NP1/PP2PPBP/RNBQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Yugoslav Sistemi
rnbq1rk1/pp2ppbp/3p1np1/2p5/2PPP3/2N1BP2/PP4PP/R2QKBNR w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Sämisch Gambiti
rnbq1rk1/pp2ppbp/3p1np1/2p5/2PPPP2/2N2N2/PP2B1PP/R1BQK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Dört Piyon Atağı, Fluid Atağı
rnbq1rk1/pp2ppbp/3p1np1/2pP2B1/2P1P3/2N2P2/PP4PP/R2QKBNR b KQ	Benoni Savunması	Benoni Savunması, King Pawn Devam Yolu, Bg5 ile
rnbq1rk1/pp2ppbp/3p1np1/2pP2B1/2P1P3/2N5/PP2BPPP/R2QK1NR b KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Benoni Savunması, İlerleme Varyantı
rnbq1rk1/pp2ppbp/3p1np1/2pP4/2P1PP2/2N2N2/PP4PP/R1BQKB1R b KQ	Şah Hint Savunması	Şah Hint Savunması, Dört Piyon Atağı, Dynamic Atağı
rnbq1rk1/pp2ppbp/3p1np1/8/3NP3/2N1BP2/PPP3PP/R2QKB1R w KQ	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı
rnbq1rk1/pp2ppbp/5np1/3p4/3P4/5NP1/PP2PPBP/RNBQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
rnbq1rk1/pp2ppbp/6p1/2Pn4/8/5NP1/PP2PPBP/RNBQ1RK1 b -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Gecikmiş Değişim Varyantı
rnbq1rk1/pp2ppbp/6p1/2p5/2BPP3/2P5/P3NPPP/R1BQK2R w KQ	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Spassky Varyantı
rnbq1rk1/pp2ppbp/6p1/2pn4/3P4/2N2NP1/PP2PPBP/R1BQ1RK1 b -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Gecikmiş Değişim Varyantı
rnbq1rk1/pp2ppbp/6p1/3p4/3Pn3/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
rnbq1rk1/pp2ppbp/6p1/3pN3/3P2n1/6P1/PP2PPBP/RNBQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
rnbq1rk1/pp3pb1/3ppnpB/2pP4/2P1P3/2N2P2/PP1Q2PP/R3KBNR b KQ	Şah Hint Savunması	Şah Hint Savunması, Steiner Atağı
rnbq1rk1/pp3pbp/2pp1np1/3Pp3/2P1P3/2N1BP2/PP4PP/R2QKBNR w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Kapalı Varyantı
rnbq1rk1/pp3pbp/2pp1np1/4p3/2PPP3/2N1BP2/PP2N1PP/R2QKB1R w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı
rnbq1rk1/pp3pbp/2pp1np1/4p3/2PPP3/2N2N2/PP2BPPP/R1BQ1RK1 w -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Donner Savunması
rnbq1rk1/pp3pbp/3p1np1/2pN2B1/2P1P3/5P2/PP1Q2PP/R3KBNR b KQ	Şah Hint Savunması	Şah Hint Savunması, Steiner Atağı
rnbq1rk1/pp3pbp/3p1np1/2pP2B1/2P5/2N2P2/PP1Q2PP/R3KBNR b KQ	Benoni Savunması	Benoni Savunması, King Pawn Devam Yolu, Bg5 ile
rnbq1rk1/pp3pbp/3p1np1/2pP4/4P3/2N1BP2/PP1Q2PP/R3KBNR b KQ	Benoni Savunması	Benoni Savunması, King Pawn Devam Yolu
rnbq1rk1/pp3pbp/3p1np1/2pP4/4P3/2N2N2/PP2BPPP/R1BQ1RK1 b -	Benoni Savunması	Benoni Savunması, Klasik Varyant, Ana Devam Yolu
rnbq1rk1/pp3pbp/3p1np1/2pP4/4P3/2N2N2/PP2BPPP/R1BQK2R w KQ	Benoni Savunması	Benoni Savunması, Klasik Varyant
rnbq1rk1/pp3pbp/3p1np1/2pP4/4P3/2N2PN1/PP4PP/R1BQKB1R b KQ	Benoni Savunması	Benoni Savunması, King Pawn Devam Yolu, Nge2 ile
rnbq1rk1/pp3pbp/3p1np1/2pP4/4PP2/2N2N2/PP2B1PP/R1BQK2R b KQ	Benoni Savunması	Benoni Savunması, Dört Piyon Atağı
rnbq1rk1/pp3pbp/3p1np1/2pP4/4PP2/2N2N2/PP4PP/R1BQKB1R w KQ	Benoni Savunması	Benoni Savunması, Dört Piyon Atağı
rnbq1rk1/pp3pbp/3p1np1/2pP4/8/2N2NP1/PP2PPBP/R1BQK2R w KQ	Benoni Savunması	Benoni Savunması, Fianchetto Varyantı
rnbq1rk1/pp3pbp/3p1np1/2ppP3/2P2P2/2N2N2/PP2B1PP/R1BQK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Dört Piyon Atağı, Florentine Gambiti
rnbq1rk1/pp3pbp/3p1np1/3pp3/2P1P3/2N1BP2/PP2N1PP/R2QKB1R w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Kapalı Varyantı, Ana Devam Yolu
rnbq1rk1/pp3pbp/3ppnp1/2pP2B1/2P1P3/2N5/PP2BPPP/R2QK1NR w KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Ana Devam Yolu
rnbq1rk1/pp3pbp/3ppnp1/2pP4/2P1PP2/2N2N2/PP2B1PP/R1BQK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Dört Piyon Atağı, Normal Atağı
rnbq1rk1/pp3pbp/4pnp1/3pN3/3P4/2N3P1/PP2PPBP/R1BQ1RK1 b -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
rnbq1rk1/pp3pbp/4pnp1/3pN3/3P4/6P1/PP2PPBP/RNBQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Ultra-Delayed Değişim Varyantı
rnbq1rk1/pp3pp1/2pb1p1p/8/3P4/2PB4/PPQ2PPP/R1B1K1NR w KQ	Caro-Kann Savunması	Caro-Kann Savunması, Tartakower Varyantı, Perlis Devam Yolu
rnbq1rk1/pp3ppp/2pb4/3p4/2PPn3/3B1N2/PP3PPP/RNBQ1RK1 w -	Petrov Savunması	Petrov Savunması, Klasik Atak, Staunton Varyantı
rnbq1rk1/pp3ppp/4p3/1B6/3PP3/5N2/P2Q1PPP/R3K2R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Kmoch Varyantı
rnbq1rk1/pp3ppp/4p3/2pn4/3P4/P1P1PP2/6PP/R1BQKBNR w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı, Botvinnik Varyantı
rnbq1rk1/pp3ppp/4p3/3n4/1b1N4/2N3P1/PP2PPBP/R1BQK2R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Romanishin Varyantı, English Hybrid
rnbq1rk1/pp3ppp/4pn2/2bp4/2P2B2/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Harrwitz Atağı, Ana Devam Yolu
rnbq1rk1/pp3ppp/4pn2/2p5/1bBP4/2N1PN2/PP3PPP/R1BQ1RK1 b -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Gligoric Sistemi, Değişim Varyantı
rnbq1rk1/pp3ppp/4pn2/2pp4/1bPP4/2N1PN2/PPQ2PPP/R1B1KB1R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Berlin Varyantı
rnbq1rk1/pp3ppp/4pn2/2pp4/1bPP4/2NBPN2/PP3PPP/R1BQK2R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Gligoric Sistemi
rnbq1rk1/pp3ppp/4pn2/8/1bBP4/2N2N2/PP3PPP/R1BQ1RK1 b -	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Gligoric Sistemi, Değişim Varyantı
rnbq1rk1/ppp1b1pp/3pp3/5p2/2PPn3/2N2NP1/PP2PPBP/R1BQ1RK1 w -	Hollanda Savunması	Hollanda Savunması, Klasik Varyant, Huisl Varyantı
rnbq1rk1/ppp1b1pp/3ppn2/5p2/2PP4/5NP1/PP2PPBP/RNBQ1RK1 w -	Hollanda Savunması	Hollanda Savunması, Klasik Varyant
rnbq1rk1/ppp1b1pp/4pn2/3p1p2/2PP4/1P3NP1/P3PPBP/RNBQ1RK1 b -	Hollanda Savunması	Hollanda Savunması, Stonewall Varyantı, Botvinnik Varyantı
rnbq1rk1/ppp1b1pp/4pn2/3p1p2/2PP4/2N2NP1/PP2PPBP/R1BQ1RK1 b -	Hollanda Savunması	Hollanda Savunması, Stonewall Varyantı
rnbq1rk1/ppp1b1pp/4pn2/3p1p2/2PP4/5NP1/PP2PPBP/RNBQ1RK1 w -	Hollanda Savunması	Hollanda Savunması, Stonewall Varyantı
rnbq1rk1/ppp1bpp1/4p2p/3p4/2PPn2B/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Lasker Savunması
rnbq1rk1/ppp1bpp1/4pB1p/3p4/2PP4/2N1PN2/PP3PPP/R2QKB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Anti-Tartakower Varyantı
rnbq1rk1/ppp1bpp1/4pn1p/3p2B1/2PP4/2N1PN2/PP3PPP/R2QKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Neo-Orthodox Varyantı
rnbq1rk1/ppp1bpp1/4pn1p/3p4/2PP3B/2N1PN2/PP3PPP/R2QKB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Neo-Orthodox Varyantı, Ana Devam Yolu
rnbq1rk1/ppp1bpp1/4pn1p/8/2pP3B/2N2N2/PP2PPPP/2RQKB1R w K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Uhlmann Varyantı
rnbq1rk1/ppp1bppp/4pn2/3p2B1/2PP4/2N1P3/PP3PPP/2RQKBNR b K	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Neo-Orthodox Varyantı
rnbq1rk1/ppp1bppp/4pn2/3p2B1/2PP4/2N1PN2/PP3PPP/R2QKB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Modern Varyant, Normal Devam Yolu
rnbq1rk1/ppp1bppp/4pn2/3p2B1/2PP4/2N2N2/PPQ1PPPP/R3KB1R b KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Miles Varyantı
rnbq1rk1/ppp1bppp/4pn2/3p4/2P5/1P2PN2/PB1P1PPP/RN1QKB1R w KQ	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması
rnbq1rk1/ppp1bppp/4pn2/3p4/2P5/1P3NP1/P2PPPBP/RNBQ1RK1 b -	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Neo-Catalan (ret)
rnbq1rk1/ppp1bppp/4pn2/3p4/2PP4/1P2PN2/PB3PPP/RN1QKB1R b KQ	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması
rnbq1rk1/ppp1bppp/4pn2/3p4/2PP4/2N1PN2/PP3PPP/R1BQKB1R w KQ	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Üç At Varyantı
rnbq1rk1/ppp1bppp/4pn2/3p4/2PP4/5NP1/PP1BPPBP/RN1Q1RK1 b -	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
rnbq1rk1/ppp1bppp/4pn2/3p4/2PP4/5NP1/PP1BPPBP/RN1QK2R w KQ	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
rnbq1rk1/ppp1bppp/4pn2/8/2BP4/2N1PN2/PP3PPP/R1BQ1RK1 b -	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Normal Varyant, Traditional Sistemi
rnbq1rk1/ppp1bppp/4pn2/8/2BP4/4PN2/PP3PPP/RNBQ1RK1 w -	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Normal Varyant, Traditional Sistemi
rnbq1rk1/ppp1bppp/4pn2/8/2pP4/5NP1/PP2PPBP/RNBQ1RK1 w -	Catalan Açılışı	Catalan Açılışı, Açık Savunması, Klasik Devam Yolu
rnbq1rk1/ppp1bppp/8/3p4/3Pn3/3B1N2/PPP2PPP/RNBQ1RK1 w -	Petrov Savunması	Petrov Savunması, Klasik Atak, Mason Varyantı
rnbq1rk1/ppp1ppb1/3p1npp/6B1/2PPP3/2N5/PP2BPPP/R2QK1NR w KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı, Flexible Savunması
rnbq1rk1/ppp1ppbp/1n4p1/8/3P4/5NP1/PP2PPBP/RNBQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Gecikmiş Değişim Varyantı
rnbq1rk1/ppp1ppbp/3p1np1/4P3/3P1P2/2N2N2/PPP3PP/R1BQKB1R b KQ	Pirc Savunması	Pirc Savunması, Austrian Atağı, Unzicker Atağı
rnbq1rk1/ppp1ppbp/3p1np1/6B1/2PPP3/2N2N2/PP3PPP/R2QKB1R b KQ	Şah Hint Savunması	Şah Hint Savunması, Zinnowitz Varyantı
rnbq1rk1/ppp1ppbp/3p1np1/6B1/2PPP3/2N2P2/PP4PP/R2QKBNR b KQ	Şah Hint Savunması	Şah Hint Savunması, Steiner Atağı
rnbq1rk1/ppp1ppbp/3p1np1/6B1/2PPP3/2N5/PP2BPPP/R2QK1NR b KQ	Şah Hint Savunması	Şah Hint Savunması, Averbakh Varyantı
rnbq1rk1/ppp1ppbp/3p1np1/8/1PPP4/4PN2/PB3PPP/RN1QKB1R b KQ	Polonya Açılışı	Polonya Açılışı, King Indian Varyantı, Sokolsky Atağı
rnbq1rk1/ppp1ppbp/3p1np1/8/2PP4/2N1PN2/PP2BPPP/R1BQK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Semi-Classical Varyantı
rnbq1rk1/ppp1ppbp/3p1np1/8/2PPP3/2N1B2P/PP3PP1/R2QKBNR b KQ	Şah Hint Savunması	Şah Hint Savunması, Karpov Sistemi
rnbq1rk1/ppp1ppbp/3p1np1/8/2PPP3/2N1B3/PP2BPPP/R2QK1NR b KQ	Şah Hint Savunması	Şah Hint Savunması, Semi-Averbakh Sistemi
rnbq1rk1/ppp1ppbp/3p1np1/8/2PPP3/2N1BN2/PP3PPP/R2QKB1R b KQ	Şah Hint Savunması	Şah Hint Savunması, Larsen Varyantı
rnbq1rk1/ppp1ppbp/3p1np1/8/2PPP3/2N2N2/PP2BPPP/R1BQK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı
rnbq1rk1/ppp1ppbp/3p1np1/8/2PPP3/2N2P2/PP2N1PP/R1BQKB1R b KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Bobotsov-Korchnoi-Petrosian Varyantı
rnbq1rk1/ppp1ppbp/3p1np1/8/2PPP3/2N2P2/PP4PP/R1BQKBNR w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Normal Savunması
rnbq1rk1/ppp1ppbp/3p1np1/8/2PPPP2/2N5/PP2B1PP/R1BQK1NR b KQ	Şah Hint Savunması	Şah Hint Savunması, Dört Piyon Atağı
rnbq1rk1/ppp1ppbp/3p1np1/8/3P1B2/4PN2/PPP1BPPP/RN1QK2R w KQ	Londra Sistemi	Londra Sistemi, Be2 ile
rnbq1rk1/ppp1ppbp/3p1np1/8/3PPP2/2N1BN2/PPP3PP/R2QKB1R b KQ	Pirc Savunması	Pirc Savunması, Austrian Atağı, Kurajica Varyantı
rnbq1rk1/ppp1ppbp/3p1np1/8/3PPP2/2N2N2/PPP3PP/R1BQKB1R w KQ	Pirc Savunması	Pirc Savunması, Austrian Atağı
rnbq1rk1/ppp1ppbp/3p1np1/8/3PPP2/2NB1N2/PPP3PP/R1BQK2R b KQ	Pirc Savunması	Pirc Savunması, Austrian Atağı, Weiss Varyantı
rnbq1rk1/ppp1ppbp/3p1np1/8/8/1P3NP1/PBPPPPBP/RN1Q1RK1 b -	Zukertort Açılışı	Zukertort Açılışı, Double Fianchetto Atağı
rnbq1rk1/ppp1ppbp/5np1/3p2B1/3P4/4PN2/PPPN1PPP/R2QKB1R w KQ	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı, Grünfeld Varyantı, Ana Devam Yolu
rnbq1rk1/ppp1ppbp/5np1/3p4/1PPP4/2N1PN2/P4PPP/R1BQKB1R b KQ	Grünfeld Savunması	Grünfeld Savunması, Makogonov Varyantı
rnbq1rk1/ppp1ppbp/5np1/3p4/2PP1B2/2N1P3/PP3PPP/2RQKBNR b K	Grünfeld Savunması	Grünfeld Savunması, Brinckmann Atağı, Grünfeld Gambiti, Capablanca Varyantı
rnbq1rk1/ppp1ppbp/5np1/3p4/2PP1B2/2N1P3/PP3PPP/R2QKBNR w KQ	Grünfeld Savunması	Grünfeld Savunması, Brinckmann Atağı, Grünfeld Gambiti
rnbq1rk1/ppp1ppbp/5np1/3p4/2PP1B2/2N1PN2/PP3PPP/R2QKB1R b KQ	Grünfeld Savunması	Grünfeld Savunması, Üç At Varyantı, Macar Varyantı
rnbq1rk1/ppp1ppbp/5np1/3p4/2PP4/1QN1PN2/PP3PPP/R1B1KB1R b KQ	Grünfeld Savunması	Grünfeld Savunması, Üç At Varyantı, Vienna Varyantı
rnbq1rk1/ppp1ppbp/5np1/3p4/2PP4/2N1PN2/PP1B1PPP/R2QKB1R b KQ	Grünfeld Savunması	Grünfeld Savunması, Opocensky Varyantı
rnbq1rk1/ppp1ppbp/5np1/3p4/2PP4/2NBPN2/PP3PPP/R1BQK2R b KQ	Grünfeld Savunması	Grünfeld Savunması, Üç At Varyantı, Paris Varyantı
rnbq1rk1/ppp1ppbp/5np1/3p4/2PP4/5NP1/PP2PPBP/RNBQ1RK1 b -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Klasik Varyant
rnbq1rk1/ppp1ppbp/5np1/3p4/3P1B2/2N1PN2/PPP1BPPP/R2QK2R b KQ	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Barry Atağı, Grünfeld Varyantı
rnbq1rk1/ppp1ppbp/5np1/3p4/8/3P1NP1/PPP1PPBP/RNBQ1RK1 w -	Şah Hint Atağı	Şah Hint Atağı, Wahls Savunması
rnbq1rk1/ppp1ppbp/5np1/8/2BP4/2N2N2/PPP3PP/R1B1QRK1 b -	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Bogoljubow Savunması, Studier Atağı
rnbq1rk1/ppp1ppbp/5np1/8/2BP4/2N2N2/PPP3PP/R1BQ1R1K b -	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Bogoljubow Savunması, Kloss Atağı
rnbq1rk1/ppp1ppbp/5np1/8/2QPP3/2N2N2/PP3PPP/R1B1KB1R b KQ	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı
rnbq1rk1/ppp1ppbp/5np1/8/2pP4/5NP1/PP2PPBP/RNBQ1RK1 w -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Klasik Varyant, Modern Savunma
rnbq1rk1/ppp1ppbp/6p1/3n4/3P4/5NP1/PP2PPBP/RNBQ1RK1 b -	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Gecikmiş Değişim Varyantı
rnbq1rk1/ppp2pbp/3p1np1/3Pp3/2P1P3/2N1BP2/PP4PP/R2QKBNR b KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Kapalı Varyantı
rnbq1rk1/ppp2pbp/3p1np1/3Pp3/2P1P3/2N2N2/PP2BPPP/R1BQK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Petrosian Varyantı
rnbq1rk1/ppp2pbp/3p1np1/4P3/2P1P3/2N2N2/PP2BPPP/R1BQK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Değişim Varyantı
rnbq1rk1/ppp2pbp/3p1np1/4p3/2PPP3/2N1BN2/PP2BPPP/R2QK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı, Gligoric-Taimanov Sistemi
rnbq1rk1/ppp2pbp/3p1np1/4p3/2PPP3/2N1BP2/PP4PP/R2QKBNR w KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Ortodoks Varyantı
rnbq1rk1/ppp2pbp/3p1np1/4p3/2PPP3/2N2N2/PP2BPPP/R1BQ1RK1 b -	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı
rnbq1rk1/ppp2pbp/3p1np1/4p3/2PPP3/2N2N2/PP2BPPP/R1BQK2R w KQ	Şah Hint Savunması	Şah Hint Savunması, Ortodoks Varyantı
rnbq1rk1/ppp2pbp/3p1np1/4p3/2PPP3/2N3P1/PP2NPBP/R1BQK2R b KQ	Şah Hint Savunması	Şah Hint Savunması, Pomar Sistemi
rnbq1rk1/ppp2pbp/4pnp1/3p4/2PP4/1QN1PN2/PP3PPP/R1B1KB1R w KQ	Grünfeld Savunması	Grünfeld Savunması, Botvinnik Varyantı
rnbq1rk1/ppp2ppp/3bpn2/3p4/2PP4/P1N1P3/1P2NPPP/R1BQKB1R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Simagin Varyantı
rnbq1rk1/ppp2ppp/4pb2/8/3PN3/5N2/PPP2PPP/R2QKB1R w KQ	Fransız Savunması	Fransız Savunması, Klasik Varyant, Burn Varyantı, Ana Devam Yolu
rnbq1rk1/ppp2ppp/4pn2/3p4/1bPP4/2N1PN2/PP3PPP/R1BQKB1R w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Ragozin Varyantı
rnbq1rk1/ppp2ppp/4pn2/3p4/1bPP4/2NBP3/PP3PPP/R1BQK1NR w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Klasik Savunma
rnbq1rk1/ppp2ppp/4pn2/3p4/1bPP4/P1N1PN2/1P3PPP/R1BQKB1R b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Sämisch Deferred
rnbq1rk1/ppp2ppp/4pn2/3p4/2PP4/P1PBP3/5PPP/R1BQK1NR b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant, Botvinnik Sistemi
rnbq1rk1/ppp2ppp/5P2/2b4Q/2pp4/2P5/PP3PPP/RNB1K1NR w KQ	Fil Açılışı	Fil Açılışı, Pratt Varyantı
rnbq1rk1/ppp2ppp/8/3pb3/2PPn3/3B4/PP3PPP/RNBQ1RK1 w -	Petrov Savunması	Petrov Savunması, Modern Atak, Trifunovic Varyantı
rnbq1rk1/pppnbppp/4p3/3pP1B1/3P3P/2N5/PPP2PP1/R2QKBNR w KQ	Fransız Savunması	Fransız Savunması, Alekhine-Chatard Atağı, Spielmann Varyantı
rnbq1rk1/pppnppbp/3p2p1/4P3/3P1P1P/2N2N2/PPP3P1/R1BQKB1R b KQ	Pirc Savunması	Pirc Savunması, Austrian Atağı, Unzicker Atağı, Bronstein Varyantı
rnbq1rk1/pppp1ppp/4pn2/8/1bPP4/2N1P3/PP2NPPP/R1BQKB1R b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Reshevsky Varyantı
rnbq1rk1/pppp1ppp/4pn2/8/1bPP4/2N1P3/PP3PPP/R1BQKBNR w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant
rnbq1rk1/pppp1ppp/4pn2/8/1bPP4/2N1PN2/PP3PPP/R1BQKB1R b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması
rnbq1rk1/pppp1ppp/4pn2/8/1bPP4/2NBP3/PP3PPP/R1BQK1NR b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Normal Varyant
rnbq1rk1/pppp1ppp/4pn2/8/2PP4/P1P1P3/5PPP/R1BQKBNR b KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı
rnbq1rk1/pppp1ppp/4pn2/8/2PP4/P1P5/4PPPP/R1BQKBNR w KQ	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı
rnbq1rk1/ppppb1pp/4p3/5p2/2PPn3/5NP1/PP2PPBP/RNBQ1RK1 w -	Hollanda Savunması	Hollanda Savunması, Alekhine Varyantı
rnbq1rk1/ppppb1pp/4pn2/5p2/2PP4/5NP1/PP2PPBP/RNBQK2R w KQ	Hollanda Savunması	Hollanda Savunması, Klasik Varyant
rnbq1rk1/ppppbppp/5n2/4p3/2B1P3/3P1N2/PPP2PPP/RNBQK2R w KQ	Fil Açılışı	Fil Açılışı, Kitchener Folly
rnbq1rk1/ppppp2p/6pb/5P2/3P4/2N5/PPP2PPP/R2QKBNR w KQ	Modern Savunma	Modern Savunma, Masur Gambiti
rnbq3r/pppp1k2/3b1n1p/8/4PQ1P/8/PPPP2P1/RNB1KB1R w KQ	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Allgaier, Horny Savunması
rnbqk1n1/pppp1p1r/7b/4N2p/2BPPppP/2N5/PPP3P1/R1BQK2R b KQq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky, Long Whip Savunması, Jaenisch Varyantı
rnbqk1nb/pp3p2/2pp4/4N1p1/2BPPp2/2N5/PPP3P1/R1BQK3 b Qq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Greco Gambiti
rnbqk1nr/1p1p1ppp/p3p3/2b5/3NP3/3B4/PPP2PPP/RNBQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Polugaevsky Varyantı
rnbqk1nr/5ppp/2p1p3/pp6/PbpP4/2N1PN2/1P1B1PPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Slav, Abrahams Varyantı
rnbqk1nr/p1p1bppp/1p2p3/3pP3/3P4/2N1B3/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Frankfurt Varyantı
rnbqk1nr/p1ppppbp/1p4p1/8/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Modern Savunma	Modern Savunma, Mongredien Savunması, Nc3 ile
rnbqk1nr/p1ppppbp/1p4p1/8/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Modern Savunma	Modern Savunma, Mongredien Savunması, Nf3 ile
rnbqk1nr/p1ppppbp/6p1/1p6/2BPP3/8/PPP2PPP/RNBQK1NR w KQkq	Modern Savunma	Modern Savunma, Bishop Atağı, Bücker Gambiti
rnbqk1nr/p4ppp/4p3/1p6/2pP4/2P1PN2/5PPP/R1BQKB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Noteboom Varyantı, Abrahams Varyantı
rnbqk1nr/pp1p1ppp/4p3/2b5/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Paulsen-Basman Savunması
rnbqk1nr/pp1pp2p/6p1/2pP1p2/2P5/2P5/P3PPPP/R1BQKBNR w KQkq	Modern Savunma	Modern Savunma, Beefeater Varyantı
rnbqk1nr/pp1ppp1p/6pb/2p5/2P1P3/5N2/PP1P1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Acton Extension
rnbqk1nr/pp1pppbp/6p1/2p5/2PP4/2N1P3/PP3PPP/R1BQKBNR b KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Queen Pterodactyl, Quiet Devam Yolu
rnbqk1nr/pp1pppbp/6p1/2p5/3PP3/2N1B3/PPP2PPP/R2QKBNR b KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Eastern, Anhanguera
rnbqk1nr/pp1pppbp/6p1/2p5/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Modern Savunma	Modern Savunma, Modern Pterodactyl
rnbqk1nr/pp1pppbp/6p1/2p5/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Hyperaccelerated Pterodactyl
rnbqk1nr/pp1pppbp/6p1/2pP4/4P3/2N5/PPP2PPP/R1BQKBNR b KQkq	Pterodactyl Savunması	Pterodactyl Savunması, Eastern, Benoni
rnbqk1nr/pp2pp1p/2P3p1/8/2Pb4/8/PP3PPP/RNBQKBNR w KQkq	Modern Savunma	Modern Savunma, Dunworthy Varyantı
rnbqk1nr/pp2ppb1/2p3p1/3pP2p/3P1P2/2N5/PPP3PP/R1BQKBNR w KQkq	Modern Savunma	Modern Savunma, Gurgenidze Savunması
rnbqk1nr/pp2ppbp/2pp2p1/8/2BPP3/2N5/PPP1QPPP/R1B1K1NR b KQkq	Modern Savunma	Modern Savunma, Anti-Modern
rnbqk1nr/pp2ppbp/2pp2p1/8/3PP3/2N2N2/PPP2PPP/R1BQKB1R w KQkq	Modern Savunma	Modern Savunma, İki At Varyantı, Suttles Varyantı
rnbqk1nr/pp3ppp/2P5/2b1p3/5P2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Pickler Gambiti
rnbqk1nr/pp3ppp/2p1p3/8/1bPP4/2N5/PP3PPP/R1BQKBNR b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Marshall Gambiti, Forgotten Varyantı
rnbqk1nr/pp3ppp/2p1p3/8/1bPPN3/8/PP1B1PPP/R2QKBNR b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Marshall Gambiti, Ana Devam Yolu
rnbqk1nr/pp3ppp/4p3/2ppP3/1b1P2Q1/2N5/PPP2PPP/R1B1KBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı, Moscow Varyantı
rnbqk1nr/pp3ppp/4p3/2ppP3/1b1P4/2N5/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı
rnbqk1nr/pp3ppp/4p3/2ppP3/1b1P4/2N5/PPPB1PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Bogoljubow Varyantı
rnbqk1nr/pp3ppp/4p3/2ppP3/1b1P4/P1N5/1PP2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı
rnbqk1nr/pp3ppp/4p3/2ppP3/3P4/P1P5/2P2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı
rnbqk1nr/pp3ppp/4p3/3pP3/1P6/2p2N2/1PP2PPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı
rnbqk1nr/pp3ppp/4p3/3pP3/1P6/2p5/1PP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Maróczy-Wallis Varyantı
rnbqk1nr/pp3ppp/4p3/b1ppP3/3P4/P1N5/1PP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Retreat Varyantı
rnbqk1nr/pp3ppp/4p3/b2pP3/1P1p4/P1N5/2P2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Retreat Varyantı, Armenian Devam Yolu
rnbqk1nr/pp3ppp/8/2ppp3/8/P2PP3/P1P2PPP/1RBQKBNR b Kkq	Sodium Atağı	Sodium Atağı, Celadon Varyantı
rnbqk1nr/ppp1bppp/3p4/4p3/2B1P3/2P2N2/PP1P1PPP/RNBQK2R b KQkq	Philidor Savunması	Philidor Savunması, Steinitz Varyantı
rnbqk1nr/ppp1bppp/3p4/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	Philidor Savunması	Philidor Savunması
rnbqk1nr/ppp1bppp/4p3/3p4/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Charousek Varyantı
rnbqk1nr/ppp1bppp/4p3/3p4/3PP3/8/PPPN1PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Morozevich Varyantı
rnbqk1nr/ppp1bppp/4p3/3pP1B1/3P4/2N5/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Vistaneckis Varyantı
rnbqk1nr/ppp1bppp/4p3/8/2PPp3/2N2P2/PP4PP/R1BQKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Charousek Varyantı, Miladinovic Gambiti
rnbqk1nr/ppp1bppp/8/3p4/4p2N/P2P2P1/1PP1PP1P/RNBQKB1R b KQkq	Macar Açılışı	Macar Açılışı, Burk Gambiti
rnbqk1nr/ppp1p1bp/3p2p1/5p2/2PPP3/2N5/PP3PPP/R1BQKBNR w KQkq	Modern Savunma	Modern Savunma, Randspringer Varyantı
rnbqk1nr/ppp1ppbp/3p2p1/8/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Modern Savunma	Modern Savunma
rnbqk1nr/ppp1ppbp/3p2p1/8/2PPP3/2N5/PP3PPP/R1BQKBNR b KQkq	Modern Savunma	Modern Savunma, Averbakh Sistemi
rnbqk1nr/ppp1ppbp/3p2p1/8/3PP3/2N2N2/PPP2PPP/R1BQKB1R b KQkq	Modern Savunma	Modern Savunma, İki At Varyantı
rnbqk1nr/ppp1ppbp/3p2p1/8/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Modern Savunma	Modern Savunma, Standard Savunması
rnbqk1nr/ppp1ppbp/3p2p1/8/3PP3/2P2N2/PP3PPP/RNBQKB1R b KQkq	Modern Savunma	Modern Savunma, Geller Sistemi
rnbqk1nr/ppp1ppbp/3p2p1/8/3PPP2/2N5/PPP3PP/R1BQKBNR b KQkq	Modern Savunma	Modern Savunma, Pseudo-Austrian Atağı
rnbqk1nr/ppp1ppbp/6p1/3p4/3P4/2N2N2/PPP1PPPP/R1BQKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı, Fianchetto Savunması
rnbqk1nr/ppp1ppbp/6p1/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Modern Savunma	Modern Savunma, Lizard Savunması, Mittenberger Gambiti
rnbqk1nr/ppp2p1p/3b4/6p1/8/5N2/PPPPP1PP/RNBQKB1R w KQkq	Bird Açılışı	Bird Açılışı, From Gambiti, Lasker Varyantı
rnbqk1nr/ppp2pb1/3p3p/6p1/2BPPp1P/3Q1N2/PPP3P1/RNB1K2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Philidor Gambiti, Schultz Varyantı
rnbqk1nr/ppp2pb1/3p3p/6p1/2BPPp1P/5N2/PPP3P1/RNBQK2R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Greco Gambiti
rnbqk1nr/ppp2pbp/3p4/6p1/2BPPp2/2P2N2/PP4PP/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Mayet Gambiti
rnbqk1nr/ppp2ppp/3b4/3Pp3/8/5N2/PPPP1PPP/RNBQKB1R w KQkq	Elephant Gambiti	Elephant Gambiti, Maróczy Gambiti
rnbqk1nr/ppp2ppp/3b4/3pp2Q/4P3/2P5/PP1P1PPP/RNB1KBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, MacLeod Atağı, Norwalde Gambiti
rnbqk1nr/ppp2ppp/3p4/2b1P3/4P3/5N2/PPPP2PP/RNBQKB1R b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik, Soldatenkov Varyantı
rnbqk1nr/ppp2ppp/3p4/2b1p3/1P2PP2/5N2/P1PP2PP/RNBQKB1R b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik Varyant, Rotlewi Karşı Gambiti
rnbqk1nr/ppp2ppp/3p4/2b1p3/4PP2/2P2N2/PP1P2PP/RNBQKB1R b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik Varyant
rnbqk1nr/ppp2ppp/4p3/3P4/1b1P4/2N5/PPP2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Gecikmiş Değişim Varyantı
rnbqk1nr/ppp2ppp/4p3/3p4/1b1PP3/2N5/PPP1NPPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Alekhine-Maróczy Gambiti
rnbqk1nr/ppp2ppp/4p3/3p4/1b1PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı
rnbqk1nr/ppp2ppp/4p3/3p4/1b1PP3/2N5/PPPB1PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Fingerslip Varyantı
rnbqk1nr/ppp2ppp/4p3/3pP3/1b1P4/2N5/PPP2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı
rnbqk1nr/ppp2ppp/4p3/8/3Pp3/P1P2P2/2P3PP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Winckelmann-Reimer Gambiti
rnbqk1nr/ppp2ppp/4p3/8/3Pp3/P1b5/1PP1NPPP/R1BQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Kabul Edilen Alekhine Gambiti
rnbqk1nr/ppp2ppp/8/2bPp3/5P2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Miles Gambiti
rnbqk1nr/ppp2ppp/8/2bpp3/2B1P3/2P5/PP1P1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Lewis Karşı Gambiti
rnbqk1nr/ppp2ppp/8/3pp3/1b1P4/2N1P3/PPP2PPP/R1BQKBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Sleipnir Gambiti
rnbqk1nr/ppp2ppp/8/4P3/1bP5/4p3/PP1B1PPP/RN1QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Lasker Tuzağı
rnbqk1nr/ppp3pp/3b4/3p1P2/3P1p2/3B1N2/PPP3PP/RNBQK2R b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Panteldakis Karşı Gambiti, Simetrik Varyant
rnbqk1nr/ppp3pp/3p4/2b1pp2/4PP2/2P2N2/PP1P2PP/RNBQKB1R w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik Varyant, Rubinstein Karşı Gambiti
rnbqk1nr/ppp3pp/4P3/2bp2N1/4p3/2N5/PPP2PPP/R1BQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Philidor Karşı Gambiti, Berger Varyantı
rnbqk1nr/ppp3pp/8/2b2p2/2BpP3/2P2N2/PP4PP/RNBQK2R b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik, Réti Varyantı
rnbqk1nr/pppp1p1p/4p1p1/8/2BbP3/5Q2/PPP2PPP/RNB1K1NR w KQkq	Modern Savunma	Modern Savunma, Bishop Atağı, Monkey Bum
rnbqk1nr/pppp1p1p/8/2b1p1p1/4PP2/5N2/PPPP2PP/RNBQKB1R w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Senechaud Karşı Gambiti
rnbqk1nr/pppp1pbp/6p1/4p3/2PPP3/8/PP3PPP/RNBQKBNR w KQkq	Modern Savunma	Modern Savunma, Neo-Modern Savunma
rnbqk1nr/pppp1pbp/8/4N3/4PppP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Paulsen Savunması
rnbqk1nr/pppp1pbp/8/6p1/2B1Pp1P/5N2/PPPP2P1/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Philidor Gambiti
rnbqk1nr/pppp1pbp/8/6p1/2B1Pp2/5N2/PPPP2PP/RNBQ1RK1 b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Hanstein Gambiti
rnbqk1nr/pppp1pbp/8/6p1/2B1Pp2/5N2/PPPP2PP/RNBQK2R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Traditional Varyantı
rnbqk1nr/pppp1ppp/4p3/4P3/1b6/8/P1PP1PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Banzai-Leong Gambiti, Pinova Gambiti
rnbqk1nr/pppp1ppp/4p3/8/1bPP4/2N5/PP2PPPP/R1BQKBNR b KQkq	Kanguru Savunması	Kanguru Savunması, Keres Savunması, Transpositional Varyantı
rnbqk1nr/pppp1ppp/4p3/8/1bPP4/8/PP2PPPP/RNBQKBNR w KQkq	Kanguru Savunması	Kanguru Savunması
rnbqk1nr/pppp1ppp/8/1Bb1p3/1P2P3/8/P1PP1PPP/RNBQK1NR b KQkq	Portekiz Açılışı	Portekiz Açılışı, Miguel Gambiti
rnbqk1nr/pppp1ppp/8/2b1p2Q/4PP2/8/PPPP2PP/RNB1KBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik Varyant, Walthoffen Atağı
rnbqk1nr/pppp1ppp/8/2b1p3/1PB1P3/8/P1PP1PPP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, McDonnell Gambiti
rnbqk1nr/pppp1ppp/8/2b1p3/2B1P3/2P5/PP1P1PPP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Philidor Varyantı
rnbqk1nr/pppp1ppp/8/2b1p3/2B1P3/8/PPPP1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Boi Varyantı
rnbqk1nr/pppp1ppp/8/2b1p3/2B1P3/8/PPPPQPPP/RNB1K1NR b KQkq	Fil Açılışı	Fil Açılışı, Lopez Varyantı
rnbqk1nr/pppp1ppp/8/2b1p3/2B1PP2/8/PPPP2PP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Stein Gambiti
rnbqk1nr/pppp1ppp/8/2b1p3/2BPP3/8/PPP2PPP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Lewis Gambiti
rnbqk1nr/pppp1ppp/8/2b1p3/4P1Q1/2N5/PPPP1PPP/R1B1KBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Giraffe Atağı
rnbqk1nr/pppp1ppp/8/2b1p3/4P3/2N5/PPPP1PPP/R1BQKBNR w KQkq	Viyana Açılışı	Viyana Açılışı, Anderssen Savunması
rnbqk1nr/pppp1ppp/8/2b1p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Busch-Gass Gambiti
rnbqk1nr/pppp1ppp/8/2b1p3/4PP2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Klasik Varyant
rnbqk1nr/pppp1ppp/8/2b1p3/8/2N2N2/PPPPPPPP/R1BQKB1R w KQkq	Van Geet Açılışı	Van Geet Açılışı, Billockus-Johansen Gambiti
rnbqk1nr/pppp1ppp/8/2b1p3/N3P3/8/PPPP1PPP/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Hamppe-Meitner Varyantı
rnbqk1nr/pppp1ppp/8/2b5/2B1P3/2p2N2/PP3PPP/RNBQK2R b KQkq	Merkez Açılışı	Merkez Açılışı, Lanc-Arnold Gambiti, Schippler Gambiti
rnbqk1nr/pppp1ppp/8/2b5/3pP3/2P2N2/PP3PPP/RNBQKB1R b KQkq	Merkez Açılışı	Merkez Açılışı, Lanc-Arnold Gambiti
rnbqk1nr/pppp1ppp/8/4p3/1bB1P3/2P5/P2P1PPP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, McDonnell Gambiti, La Bourdonnais-Denker Gambiti
rnbqk1nr/pppp1ppp/8/4p3/1bB1PP2/8/P1PP2PP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, McDonnell Gambiti, McDonnell Double Gambiti
rnbqk1nr/pppp1ppp/8/4p3/1bP5/2N5/PP1PPPPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Kramnik-Shirov Counterattack
rnbqk1nr/pppp1ppp/8/8/1bB1P3/8/PB3PPP/RN1QK1NR w KQkq	Kabul Edilen Danimarka Gambiti	Kabul Edilen Danimarka Gambiti, Copenhagen Savunması
rnbqk1nr/pppp1ppp/8/8/2B1P2b/5N2/PPPP3p/RNBQ1R1K b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Cunningham Savunması, Bertin Gambiti
rnbqk1nr/pppp1ppp/8/8/2B1Pp1b/5NP1/PPPP3P/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Cunningham Savunması, Bertin Gambiti
rnbqk1nr/pppp1ppp/8/8/2BPP2b/5N2/P1P4p/RNBQ1R1K b kq	Fil Açılışı	Fil Açılışı, Dört Piyon Gambiti
rnbqk1nr/pppp2pp/8/2b1pP2/5P2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Panteldakis Karşı Gambiti, Schiller Savunması
rnbqk1nr/ppppbp1p/8/4N3/4PppP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky, Polerio Savunması
rnbqk1nr/ppppbppp/8/8/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Cunningham Savunması
rnbqk1nr/ppppp1bp/6p1/5p2/3P4/6PN/PPP1PPBP/RNBQK2R b KQkq	Hollanda Savunması	Hollanda Savunması, Leningrad Varyantı, Carlsbad Varyantı
rnbqk1nr/ppppppbp/6p1/8/2BPP3/8/PPP2PPP/RNBQK1NR b KQkq	Modern Savunma	Modern Savunma, Bishop Atağı
rnbqk1nr/ppppppbp/6p1/8/3PP3/2N5/PPP2PPP/R1BQKBNR b KQkq	Modern Savunma	Modern Savunma, Standard Devam Yolu
rnbqk1nr/ppppppbp/6p1/8/3PP3/3B4/PPP2PPP/RNBQK1NR b KQkq	Modern Savunma	Modern Savunma, Wind Gambiti
rnbqk1nr/ppppppbp/6p1/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Modern Savunma	Modern Savunma
rnbqk1nr/ppppppbp/6p1/8/3PP3/8/PPPB1PPP/RN1QKBNR b KQkq	Modern Savunma	Modern Savunma, Westermann Gambiti
rnbqk1nr/ppppppbp/6p1/8/3PPP2/8/PPP3PP/RNBQKBNR b KQkq	Modern Savunma	Modern Savunma, Three Pawns Atağı
rnbqk1nr/ppppppbp/8/6p1/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Myers Gambiti
rnbqk1nr/ppppppbp/8/6p1/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Borg Savunması	Borg Savunması, Borg Gambiti
rnbqk1r1/ppp2p1p/4pn1Q/8/1b1Pp3/2N5/PPPB1PPP/R3KBNR b KQq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Fingerslip Varyantı, Ana Devam Yolu
rnbqk1r1/ppp2pP1/4p3/3p4/1b1P2Qp/2N5/PPP2PP1/R3KBNR b KQq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Grigoriev Varyantı
rnbqk2r/1p2bp2/p2ppn1p/6p1/3NPP1B/2N2Q2/PPP3PP/R3KB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Goteborg Varyantı
rnbqk2r/1p2bppp/p2p1n2/4p3/4P3/1NN1B2P/PPP2PP1/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, İngiliz Atağı
rnbqk2r/1p2bppp/p2p1n2/4p3/4P3/1NN1BP2/PPP3PP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, İngiliz Atağı
rnbqk2r/1p2bppp/p2ppn2/6B1/3NPP2/2N5/PPP3PP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı
rnbqk2r/1p2bppp/p2ppn2/8/2B1P3/2N2N2/PP2QPPP/R1B2RK1 w kq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Finegold Savunması
rnbqk2r/1p3ppp/p3pn2/2b5/2B5/4PN2/PP3PPP/RNBQ1RK1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Furman Varyantı
rnbqk2r/1pp1bppp/p3pn2/8/2BP4/4PN2/PP3PPP/RNBQ1RK1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Normal Varyant, Traditional Sistemi
rnbqk2r/1ppnbppp/p3p3/3pP1B1/3P3P/2N5/PPP2PP1/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Alekhine-Chatard Atağı, Maróczy Varyantı
rnbqk2r/1ppp1ppp/4pn2/p7/1bPP4/5N2/PP1BPPPP/RN1QKB1R w KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması, Wade-Smyslov Varyantı
rnbqk2r/p1p1bppp/1p2pn2/3p4/2P5/1P3NP1/P2PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Neo-Catalan (ret), Early b3
rnbqk2r/p1p2ppp/1p1b1n2/3p4/3P4/2N1PN2/PP3PPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı
rnbqk2r/p1p2ppp/1p1bpn2/3p4/2PP4/2NBPN2/PP3PPP/R1BQK2R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, e3 ile
rnbqk2r/p1pp1ppp/1p2p3/8/1bPPn3/2N1P3/PP2NPPP/R1BQKB1R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı, American Varyantı
rnbqk2r/p1pp1ppp/1p2p3/8/1bPPn3/2N1PN2/PPQ2PPP/R1B1KB1R b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rnbqk2r/p1pp1ppp/1p2pn2/8/1bPP4/2N1P3/PP2NPPP/R1BQKB1R b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rnbqk2r/p1pp1ppp/1p2pn2/8/1bPP4/2N1P3/PP3PPP/R1BQKBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı
rnbqk2r/p1pp1ppp/5n2/1pb1p3/2B1P3/2N5/PPPPNPPP/R1BQK2R w KQkq	Viyana Açılışı	Viyana Açılışı, Stanley Varyantı, Eifel Gambiti
rnbqk2r/p2p1pp1/4pn1p/1ppP4/1bP4B/2N5/PP2PPPP/R2QKBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Leningrad Varyantı, Averbakh Gambiti
rnbqk2r/p2p1ppp/1p2pn2/2p5/2PP4/P1P1P3/5PPP/R1BQKBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı, O'Kelly Varyantı
rnbqk2r/p2p1ppp/1p2pn2/b1p5/2PP4/P1N1P3/1P2NPPP/R1BQKB1R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, St. Petersburg Varyantı, Romanishin-Psakhis Varyantı
rnbqk2r/p2p1ppp/4pn2/1ppP4/1bP5/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Üç At Varyantı, Shocron Gambiti
rnbqk2r/pp1n1ppp/4p3/2bpP3/5PQ1/2N5/PPP3PP/R1B1KBNR b KQkq	Fransız Savunması	Fransız Savunması, Steinitz Varyantı, Bradford Atağı Varyantı
rnbqk2r/pp1nbppp/4p3/2ppP1B1/3P3P/2N5/PPP2PP1/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Alekhine-Chatard Atağı, Breyer Varyantı
rnbqk2r/pp1p1ppp/2p2n2/2b1p3/2P5/2N3P1/PP1PPPBP/R1BQK1NR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, İki At Varyantı, Keres Varyantı
rnbqk2r/pp1p1ppp/3b1n2/2pP4/8/2N5/PP2PPPP/R1BQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Modern Varyant, Snake Varyantı
rnbqk2r/pp1p1ppp/4p3/2pP4/1bP1n3/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Üç At Varyantı, Euwe Varyantı
rnbqk2r/pp1p1ppp/4pn2/2P5/2P5/2b5/PPQ1PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Berlin Varyantı, Steiner Varyantı
rnbqk2r/pp1p1ppp/4pn2/2p5/1bPP4/2N1P3/PP2NPPP/R1BQKB1R b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Rubinstein Sistemi, Rubinstein Varyantı
rnbqk2r/pp1p1ppp/4pn2/2p5/1bPP4/2N1P3/PP3PPP/R1BQKBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Rubinstein Sistemi
rnbqk2r/pp1p1ppp/4pn2/2p5/1bPP4/2N5/PPQ1PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Berlin Varyantı
rnbqk2r/pp1p1ppp/4pn2/2p5/1bPP4/5N2/PP1BPPPP/RN1QKB1R w KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması, Vitolins Varyantı
rnbqk2r/pp1p1ppp/4pn2/2p5/2PP4/P1P1P3/5PPP/R1BQKBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı
rnbqk2r/pp1p1ppp/4pn2/2pP4/1bP5/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Üç At Varyantı, Korchnoi Varyantı
rnbqk2r/pp1p1ppp/4pn2/4P3/1b1N4/2N5/PPP2PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Pin Varyantı, Koch Varyantı
rnbqk2r/pp1p1ppp/4pn2/8/1b1NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Pin Varyantı
rnbqk2r/pp1p1ppp/5n2/4p3/1b1NP3/2NB4/PPP2PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Pin Varyantı, Jaffe Varyantı
rnbqk2r/pp1pp1bp/2p3pn/5p2/3P4/5NP1/PPP1PPBP/RNBQ1RK1 w kq	Hollanda Savunması	Hollanda Savunması, Leningrad, Basman Sistemi
rnbqk2r/pp1pppbp/5np1/2p3B1/3P4/5N2/PPPNPPPP/R2QKB1R w KQkq	Torre Atağı	Torre Atağı, Fianchetto Savunması, Euwe Varyantı
rnbqk2r/pp2bppp/2p1pn2/3p4/2P5/1P3NP1/PB1PPPBP/RN1QK2R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı
rnbqk2r/pp2bppp/2p1pn2/6B1/2BP4/2N1PN2/PP3PPP/R2QK2R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
rnbqk2r/pp2bppp/2p2n2/3p2B1/3P4/2N1P3/PP3PPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Positional Varyantı
rnbqk2r/pp2bppp/4pn2/2pp4/2P5/1P3NP1/P2PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Neo-Catalan (ret), Early b3
rnbqk2r/pp2npQp/4p3/3pP3/3p4/P1P5/2P2PPP/R1B1KBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Poisoned Pawn Varyantı
rnbqk2r/pp2npbp/3p2p1/2pP4/4P3/2N2N2/PP3PPP/R1BQKB1R w KQkq	Benoni Savunması	Benoni Savunması, Franco-Sicilian Hybrid
rnbqk2r/pp2nppp/2pb4/3p4/2PPp1P1/2N4P/PP2PPB1/R1BQK1NR w KQkq	Grob Açılışı	Grob Açılışı, Keene Savunması, Ana Devam Yolu
rnbqk2r/pp2nppp/4p3/2ppP3/1b1P1P2/2N5/PPPB2PP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Bogoljubow Varyantı, Icelandic Savunması
rnbqk2r/pp2nppp/4p3/2ppP3/3P3P/P1P5/2P2PP1/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı, h4 ile
rnbqk2r/pp2nppp/4p3/2ppP3/3P4/P1P2N2/2P2PPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Positional Varyantı
rnbqk2r/pp2nppp/4p3/2ppP3/3P4/P1P5/2P2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı
rnbqk2r/pp2nppp/4p3/2ppP3/3P4/P1PB4/2P2PPP/R1BQK1NR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı, Bd3 ile
rnbqk2r/pp2nppp/4p3/2ppP3/P2P4/2P5/2P2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, İlerleme Varyantı, Smyslov Varyantı
rnbqk2r/pp2ppbp/3p1np1/2p5/3P1B2/4PN1P/PPP1BPP1/RN1QK2R b KQkq	Londra Sistemi	Londra Sistemi, Be2 ile
rnbqk2r/pp2ppbp/3p1np1/2p5/3PPP2/2N2N2/PPP3PP/R1BQKB1R w KQkq	Pirc Savunması	Pirc Savunması, Austrian Atağı, Ejderha Dizilişi
rnbqk2r/pp2ppbp/3p1np1/8/3NP3/2N1B3/PPP1BPPP/R2QK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant
rnbqk2r/pp2ppbp/3p1np1/8/3NP3/2N1BP2/PPP3PP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Yugoslav Atağı, Early Deviations
rnbqk2r/pp2ppbp/5np1/3P4/3P4/2N5/PP3PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı, Fianchetto Savunması, Fianchetto Gambiti
rnbqk2r/pp2ppbp/6p1/2p5/3PP3/2P2N1P/P4PP1/R1BQKB1R b KQkq	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Modern Değişim Varyantı, Kramnik Devam Yolu
rnbqk2r/pp2ppbp/6p1/2p5/3PP3/2P2N2/P4PPP/1RBQKB1R b Kkq	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Modern Değişim Varyantı
rnbqk2r/pp2ppbp/6p1/2p5/3PP3/2P2N2/P4PPP/R1BQKB1R w KQkq	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Modern Değişim Varyantı
rnbqk2r/pp3pbp/3p1np1/1BpP4/4PP2/2N5/PP4PP/R1BQK1NR b KQkq	Benoni Savunması	Benoni Savunması, Taimanov Varyantı
rnbqk2r/pp3pbp/3p1np1/2pP2B1/4P3/2N2N2/PP3PPP/R2QKB1R b KQkq	Benoni Savunması	Benoni Savunması, Klasik Varyant, Averbakh-Grivas Atağı
rnbqk2r/pp3pbp/3p1np1/2pP2B1/4P3/2N2P2/PP4PP/R2QKBNR b KQkq	Benoni Savunması	Benoni Savunması, King Pawn Devam Yolu, Bg5 ile
rnbqk2r/pp3pbp/3p1np1/2pP4/4P3/2N1BP2/PP4PP/R2QKBNR b KQkq	Benoni Savunması	Benoni Savunması, King Pawn Devam Yolu, Be3 ile
rnbqk2r/pp3pbp/3p1np1/2pP4/4P3/2N2N1P/PP3PP1/R1BQKB1R b KQkq	Benoni Savunması	Benoni Savunması, Klasik Varyant, New York Varyantı
rnbqk2r/pp3pbp/3p1np1/2pP4/4P3/2N2N2/PP2BPPP/R1BQK2R b KQkq	Benoni Savunması	Benoni Savunması, Klasik Varyant, Traditional Varyantı
rnbqk2r/pp3pbp/3p1np1/2pP4/4P3/2N2P2/PP2N1PP/R1BQKB1R b KQkq	Benoni Savunması	Benoni Savunması, King Pawn Devam Yolu, Nge2 ile
rnbqk2r/pp3pbp/3p1np1/2pP4/4P3/2N2P2/PP4PP/R1BQKBNR w KQkq	Benoni Savunması	Benoni Savunması, King Pawn Devam Yolu
rnbqk2r/pp3pbp/3p1np1/2pPP3/5P2/2N5/PP4PP/R1BQKBNR b KQkq	Benoni Savunması	Benoni Savunması, Mikenas Varyantı
rnbqk2r/pp3pp1/3ppn1p/2pP4/1bP4B/2N5/PP2PPPP/R2QKBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Leningrad Varyantı, Benoni Savunması
rnbqk2r/pp3ppp/2pbpn2/3p4/2P5/1PN1PN2/P2P1PPP/R1BQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Gurevich Sistemi
rnbqk2r/pp3ppp/4p3/2Pn4/8/P1P2P2/4P1PP/R1BQKBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı, Keres Varyantı
rnbqk2r/pp3ppp/4p3/2pp4/2PPn3/P7/1PQ1PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Modern Varyant
rnbqk2r/pp3ppp/4pn2/2pP4/3P4/P1P2P2/4P1PP/R1BQKBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı
rnbqk2r/pp3ppp/4pn2/2pp4/2PP4/P1Q5/1P2PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Romanishin Gambiti
rnbqk2r/pp3ppp/4pn2/3p4/1bPP4/2N2N2/PP3PPP/R1BQKB1R w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı, Ana Devam Yolu
rnbqk2r/pp4pp/2pbpn2/3p1p2/2PP4/5NP1/PP2PPBP/RNBQ1RK1 w kq	Hollanda Savunması	Hollanda Savunması, Stonewall Varyantı, Modern Varyant
rnbqk2r/pp4pp/4p3/2Pn1p2/8/P1P2P2/4P1PP/R1BQKBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı, Romanovsky Varyantı
rnbqk2r/ppp1bp1p/4pp2/8/3PN3/8/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Burn Varyantı, Morozevich Devam Yolu
rnbqk2r/ppp1bppp/4p3/3p2B1/2PPn3/2N1P3/PP3PPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Lasker Savunması
rnbqk2r/ppp1bppp/4p3/3pP1B1/3Pn3/2N5/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Tartakower Varyantı
rnbqk2r/ppp1bppp/4p3/3pP3/3P2Q1/2N5/PPP2PPP/R3KBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Richter Atağı
rnbqk2r/ppp1bppp/4pB2/3p4/2PP4/2N5/PP2PPPP/R2QKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Modern Varyant, Heral Varyantı
rnbqk2r/ppp1bppp/4pB2/3p4/3PP3/2N5/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Richter Atağı
rnbqk2r/ppp1bppp/4pn2/3p2B1/2PP4/2N2N2/PP2PPPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
rnbqk2r/ppp1bppp/4pn2/3p2B1/2PP4/2N5/PP2PPPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
rnbqk2r/ppp1bppp/4pn2/3p2B1/3PP3/2N5/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Normal Varyant
rnbqk2r/ppp1bppp/4pn2/3p4/2P5/1P3NP1/P2PPPBP/RNBQK2R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Neo-Catalan (ret), Early b3
rnbqk2r/ppp1bppp/4pn2/3p4/2P5/5NP1/PP1PPPBP/RNBQ1RK1 b kq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Neo-Catalan (ret)
rnbqk2r/ppp1bppp/4pn2/3p4/2P5/5NP1/PP1PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Neo-Catalan (ret)
rnbqk2r/ppp1bppp/4pn2/3p4/2PP1B2/2N2N2/PP2PPPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Harrwitz Atağı
rnbqk2r/ppp1bppp/4pn2/3p4/2PP4/5NP1/PP1BPPBP/RN1QK2R b KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
rnbqk2r/ppp1bppp/4pn2/3p4/2PP4/5NP1/PP2PPBP/RNBQK2R b KQkq	Catalan Açılışı	Catalan Açılışı, Kapalı
rnbqk2r/ppp1bppp/4pn2/3p4/8/5NP1/PPPPPPBP/RNBQ1RK1 w kq	Şah Hint Atağı	Şah Hint Atağı, e6 ile
rnbqk2r/ppp1bppp/4pn2/6B1/2pP4/2N2N2/PP2PPPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
rnbqk2r/ppp1bppp/4pn2/6B1/2pPP3/2N2N2/PP3PPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
rnbqk2r/ppp1bppp/4pn2/6B1/3PN3/8/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant
rnbqk2r/ppp1bppp/4pn2/8/2pP4/5NP1/PP2PPBP/RNBQK2R w KQkq	Catalan Açılışı	Catalan Açılışı, Açık Savunması, Klasik Devam Yolu
rnbqk2r/ppp1bppp/8/3pP3/4n3/2N2N2/PPPP2PP/R1BQKB1R w KQkq	Viyana Açılışı	Viyana Açılışı, Viyana Gambiti, Breyer Varyantı
rnbqk2r/ppp1npbp/6p1/3pp3/8/3P1NP1/PPP1PPBP/RNBQ1RK1 w kq	Şah Hint Atağı	Şah Hint Atağı, Pachman Sistemi
rnbqk2r/ppp1nppp/4p3/3p4/1b1PP3/8/PPPB1PPP/RN1QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Fingerslip Varyantı, Schwarz Devam Yolu
rnbqk2r/ppp1nppp/8/3p3Q/1b1P4/2NB4/PPP2PPP/R1B1K1NR b KQkq	Fransız Savunması	Fransız Savunması, Winawer Varyantı, Değişim Varyantı, Canal Atağı
rnbqk2r/ppp1ppbp/1n1p2p1/4P3/P2P4/1B3N2/1PP2PPP/RNBQK2R b KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Keres Varyantı
rnbqk2r/ppp1ppbp/1n4p1/8/3PP3/6P1/PP2NPBP/RNBQK2R b KQkq	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, g3 ile
rnbqk2r/ppp1ppbp/3p1np1/6B1/2PP4/2N2N2/PP2PPPP/R2QKB1R b KQkq	Şah Hint Savunması	Şah Hint Savunması, Smyslov Varyantı
rnbqk2r/ppp1ppbp/3p1np1/6B1/2PPP3/2N5/PP3PPP/R2QKBNR b KQkq	Şah Hint Savunması	Şah Hint Savunması, Hızlandırılmış Averbakh Varyantı
rnbqk2r/ppp1ppbp/3p1np1/8/2BPPP2/2N5/PPP3PP/R1BQK1NR b KQkq	Pirc Savunması	Pirc Savunması, Austrian Atağı, Ljubojevic Varyantı
rnbqk2r/ppp1ppbp/3p1np1/8/2PP4/2N2NP1/PP2PP1P/R1BQKB1R b KQkq	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Gecikmiş Fianchetto
rnbqk2r/ppp1ppbp/3p1np1/8/2PPP3/2N2N2/PP3PPP/R1BQKB1R b KQkq	Şah Hint Savunması	Şah Hint Savunması, Normal Varyant, Rare Defenses
rnbqk2r/ppp1ppbp/3p1np1/8/2PPP3/2N2P2/PP4PP/R1BQKBNR b KQkq	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı
rnbqk2r/ppp1ppbp/3p1np1/8/2PPP3/2N3P1/PP3P1P/R1BQKBNR b KQkq	Şah Hint Savunması	Şah Hint Savunması, Normal Varyant, Deferred Fianchetto
rnbqk2r/ppp1ppbp/3p1np1/8/2PPP3/2N4P/PP3PP1/R1BQKBNR b KQkq	Şah Hint Savunması	Şah Hint Savunması, Makogonov Varyantı
rnbqk2r/ppp1ppbp/3p1np1/8/2PPP3/2N5/PP2BPPP/R1BQK1NR b KQkq	Şah Hint Savunması	Şah Hint Savunması, Normal Varyant, Standard Development
rnbqk2r/ppp1ppbp/3p1np1/8/2PPP3/2N5/PP2NPPP/R1BQKB1R b KQkq	Şah Hint Savunması	Şah Hint Savunması, Kramer Varyantı
rnbqk2r/ppp1ppbp/3p1np1/8/2PPP3/2N5/PP3PPP/R1BQKBNR w KQkq	Şah Hint Savunması	Şah Hint Savunması, Normal Varyant
rnbqk2r/ppp1ppbp/3p1np1/8/2PPP3/4BP2/PP4PP/RN1QKBNR b KQkq	Modern Savunma	Modern Savunma, Averbakh Varyantı, Pseudo-Sämisch
rnbqk2r/ppp1ppbp/3p1np1/8/2PPPP2/2N5/PP4PP/R1BQKBNR b KQkq	Şah Hint Savunması	Şah Hint Savunması, Dört Piyon Atağı
rnbqk2r/ppp1ppbp/3p1np1/8/3P1B2/3BPN2/PPP2PPP/RN1QK2R b KQkq	Londra Sistemi	Londra Sistemi, Bd3 ile
rnbqk2r/ppp1ppbp/3p1np1/8/3P1B2/4PN2/PPP1BPPP/RN1QK2R b KQkq	Londra Sistemi	Londra Sistemi, Be2 ile
rnbqk2r/ppp1ppbp/3p1np1/8/3P1B2/4PN2/PPP2PPP/RN1QKB1R w KQkq	Londra Sistemi	Londra Sistemi
rnbqk2r/ppp1ppbp/3p1np1/8/3P4/3BPN2/PPP2PPP/RNBQK2R w KQkq	Hint Savunması	Hint Savunması, Colle Sistemi, King Indian Varyantı
rnbqk2r/ppp1ppbp/3p1np1/8/3PP1P1/2N5/PPP1BP1P/R1BQK1NR b KQkq	Pirc Savunması	Pirc Savunması, Chinese Varyantı
rnbqk2r/ppp1ppbp/3p1np1/8/3PP2P/2N5/PPP1BPP1/R1BQK1NR b KQkq	Pirc Savunması	Pirc Savunması, Bayonet Atağı
rnbqk2r/ppp1ppbp/3p1np1/8/3PP3/2N2N1P/PPP2PP1/R1BQKB1R b KQkq	Pirc Savunması	Pirc Savunması, Klasik Varyant, Schlechter Varyantı
rnbqk2r/ppp1ppbp/3p1np1/8/3PP3/2N2N2/PPP1BPPP/R1BQK2R b KQkq	Pirc Savunması	Pirc Savunması, Klasik Varyant, Quiet Sistemi
rnbqk2r/ppp1ppbp/3p1np1/8/3PP3/2N2N2/PPP2PPP/R1BQKB1R w KQkq	Pirc Savunması	Pirc Savunması, Klasik Varyant
rnbqk2r/ppp1ppbp/5np1/3p2B1/2PP4/2N2N2/PP2PPPP/R2QKB1R b KQkq	Grünfeld Savunması	Grünfeld Savunması, Üç At Varyantı, Petrosian Sistemi
rnbqk2r/ppp1ppbp/5np1/3p4/2PP1B2/2N2N2/PP2PPPP/R2QKB1R b KQkq	Grünfeld Savunması	Grünfeld Savunması, Üç At Varyantı, Macar Atağı
rnbqk2r/ppp1ppbp/5np1/3p4/2PP4/1QN2N2/PP2PPPP/R1B1KB1R b KQkq	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı
rnbqk2r/ppp1ppbp/5np1/3p4/2PP4/2N1PN2/PP3PPP/R1BQKB1R b KQkq	Grünfeld Savunması	Grünfeld Savunması, Üç At Varyantı, Burille Varyantı
rnbqk2r/ppp1ppbp/5np1/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Grünfeld Savunması	Grünfeld Savunması, Üç At Varyantı
rnbqk2r/ppp1ppbp/5np1/3p4/2PP4/5NP1/PP2PPBP/RNBQK2R b KQkq	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, g3 ile
rnbqk2r/ppp1ppbp/5np1/3p4/2PP4/6P1/PP2PPBP/RNBQK1NR w KQkq	Grünfeld Savunması	Grünfeld Savunması, Counterthrust Varyantı
rnbqk2r/ppp1ppbp/5np1/3p4/3P1B2/2N2N2/PPP1PPPP/R2QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Barry Atağı
rnbqk2r/ppp1ppbp/5np1/3p4/3P1B2/2N2N2/PPPQPPPP/R3KB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Barry Atağı, Tarzan Atağı
rnbqk2r/ppp1ppbp/5np1/3p4/3P4/3BPN2/PPP2PPP/RNBQK2R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi, Grünfeld Dizilişi
rnbqk2r/ppp1ppbp/5np1/3p4/Q1PP4/2N2N2/PP2PPPP/R1B1KB1R b KQkq	Grünfeld Savunması	Grünfeld Savunması, Flohr Varyantı
rnbqk2r/ppp1ppbp/5np1/4N3/2BP4/2N5/PPP3PP/R1BQK2R b KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Bogoljubow Savunması, Nimzowitsch Atağı
rnbqk2r/ppp1ppbp/5np1/8/2BP3P/2N2N2/PPP3P1/R1BQK2R b KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Bogoljubow Savunması, Mad Dog Atağı
rnbqk2r/ppp1ppbp/6p1/3n4/3P4/5NP1/PP2PPBP/RNBQK2R b KQkq	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Değişim Varyantı
rnbqk2r/ppp1ppbp/6p1/3n4/3P4/6P1/PP2PPBP/RNBQK1NR w KQkq	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Değişim Varyantı
rnbqk2r/ppp1ppbp/6p1/8/2BPP3/2P5/P4PPP/R1BQK1NR b KQkq	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Klasik Varyant
rnbqk2r/ppp1ppbp/6p1/8/3PP3/2P2N2/P4PPP/R1BQKB1R b KQkq	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Modern Değişim Varyantı
rnbqk2r/ppp2p1p/3b1n2/3PN3/2B2ppP/8/PPPP2P1/RNBQ1RK1 b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky, Rice Gambiti
rnbqk2r/ppp2p1p/3b1n2/3PN3/2B2ppP/8/PPPP2P1/RNBQK2R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Anderssen Savunması
rnbqk2r/ppp2p1p/3b4/3PN3/2BP1npP/8/PPP3P1/RN1QK2R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Anderssen-Cordel Gambiti
rnbqk2r/ppp2p1p/5n2/3Pb3/2B2ppP/8/PPPP2P1/RNBQ1RK1 w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Rice Gambiti
rnbqk2r/ppp2p2/4p1pp/3pP3/3Pn1Q1/2P5/P1PB1PPP/R3KBNR w KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Lasker Varyantı
rnbqk2r/ppp2pbp/5n2/3PN3/2B2ppP/8/PPPP2P1/RNBQK2R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Paulsen Savunması Deferred
rnbqk2r/ppp2pbp/6p1/3np3/8/2N2NP1/PP1PPPBP/R1BQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Grünfeld Savunması, Korchnoi Varyantı
rnbqk2r/ppp2pp1/4pP1p/3p2B1/1b1P4/2N5/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Chigorin Varyantı
rnbqk2r/ppp2pp1/4pn1p/3pP3/1b1P3B/2N5/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Bernstein Varyantı
rnbqk2r/ppp2pp1/4pn1p/3pP3/1b1P4/2N1B3/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Janowski Varyantı
rnbqk2r/ppp2pp1/4pn1p/3pP3/1b1P4/2N5/PPP2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Dr. Olland Varyantı
rnbqk2r/ppp2pp1/4pn1p/3pP3/3P4/2b5/PPPB1PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Lasker Varyantı
rnbqk2r/ppp2ppp/3b3n/8/3P4/5N2/PPP1P1PP/RNBQKB1R b KQkq	Bird Açılışı	Bird Açılışı, From Gambiti, Lipke Varyantı
rnbqk2r/ppp2ppp/3b4/3p4/3Pn3/3B1N2/PPP2PPP/RNBQK2R w KQkq	Petrov Savunması	Petrov Savunması, Klasik Atak, Marshall Varyantı
rnbqk2r/ppp2ppp/3bpn2/3p4/2P5/5NP1/PP1PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Bogoljubow Savunması
rnbqk2r/ppp2ppp/4p3/3p4/2PPn3/P1Q5/1P2PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Noa Varyantı, Ana Devam Yolu
rnbqk2r/ppp2ppp/4p3/3p4/2PPn3/P7/1PQ1PPPP/R1B1KBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Noa Varyantı
rnbqk2r/ppp2ppp/4pn2/3P2B1/1b1P4/2N5/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Değişim Varyantı
rnbqk2r/ppp2ppp/4pn2/3p2B1/1b1PP3/2N5/PPP1NPPP/R2QKB1R b KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Wolf Gambiti
rnbqk2r/ppp2ppp/4pn2/3p2B1/1b1PP3/2N5/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı
rnbqk2r/ppp2ppp/4pn2/3p2B1/1bPP4/5N2/PP2PPPP/RN1QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Vienna Varyantı
rnbqk2r/ppp2ppp/4pn2/3p4/1bPP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ragozin Savunması
rnbqk2r/ppp2ppp/4pn2/3p4/1bPP4/2N5/PPQ1PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Noa Varyantı
rnbqk2r/ppp2ppp/4pn2/3p4/1bPP4/P1N5/1PQ1PPPP/R1B1KBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Noa Varyantı
rnbqk2r/ppp2ppp/4pn2/3p4/QbPP4/2N2N2/PP2PPPP/R1B1KB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ragozin Savunması, Alekhine Varyantı
rnbqk2r/ppp2ppp/4pn2/3pP1B1/1b1P4/2N5/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, İlerleme Varyantı
rnbqk2r/ppp2ppp/4pn2/6B1/1bpP4/2N2N2/PP2PPPP/R2QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Ragozin Savunması, Vienna Varyantı
rnbqk2r/ppp2ppp/5n2/2bBp3/3PP3/2P5/PP3PPP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Lewis Karşı Gambiti, Walker Varyantı
rnbqk2r/ppp2ppp/5n2/2bBp3/4P3/2P5/PP1P1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Lewis Karşı Gambiti
rnbqk2r/ppp2ppp/5n2/3P4/1b3P2/2NPp3/PPPB2PP/R2QKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Charousek Gambiti, Morphy Savunması
rnbqk2r/ppp2ppp/5n2/3p4/1b1P4/2N5/PPQ1PPPP/R1B1KBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant, Noa Varyantı
rnbqk2r/pppn1pp1/4p2p/3pP3/1b1P4/2N5/PPPB1PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, McCutcheon Varyantı, Tartakower Varyantı
rnbqk2r/pppnb1pp/4pp2/3pP1B1/3P3P/2N5/PPP2PP1/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Alekhine-Chatard Atağı, Teichmann Varyantı
rnbqk2r/pppnbppp/4p3/3pP1B1/3P3P/2N5/PPP2PP1/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Alekhine-Chatard Atağı
rnbqk2r/pppp1ppp/4pn2/6B1/1bPP4/2N5/PP2PPPP/R2QKBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Leningrad Varyantı
rnbqk2r/pppp1ppp/4pn2/8/1bP3P1/2N2N2/PP1PPP1P/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Zvjaginsev-Krasenkow Atağı
rnbqk2r/pppp1ppp/4pn2/8/1bP5/2N2N2/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Nimzo-English
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/1QN5/PP2PPPP/R1B1KBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Spielmann Varyantı
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/2N1P3/PP3PPP/R1BQKBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Rubinstein Sistemi
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Üç At Varyantı
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/2N2P2/PP2P1PP/R1BQKBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Kmoch Varyantı
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/2N3P1/PP2PP1P/R1BQKBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Romanishin Varyantı
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/2N5/PPQ1PPPP/R1B1KBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Klasik Varyant
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/2NQ4/PP2PPPP/R1B1KBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Mikenas Atağı
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/5N2/PP1NPPPP/R1BQKB1R b KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması, Grünfeld Varyantı
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/8/PP1NPPPP/RNBQKB1R b KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması, New England Varyantı
rnbqk2r/pppp1ppp/4pn2/8/1bPP4/P1N5/1P2PPPP/R1BQKBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Sämisch Varyantı
rnbqk2r/pppp1ppp/4pn2/8/1bPPP3/2N5/PP3PPP/R1BQKBNR b KQkq	Nimzo-Hint Savunması	Nimzo-Hint Savunması, Dilworth Gambiti
rnbqk2r/pppp1ppp/4pn2/8/2PP4/5N2/PP1bPPPP/RN1QKB1R w KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması, Değişim Varyantı
rnbqk2r/pppp1ppp/5n2/2b1p3/2B1P3/2NP4/PPP2PPP/R1BQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Vienna Hybrid, Spielmann Atağı
rnbqk2r/pppp1ppp/5n2/2b1p3/2B1PP2/8/PPPPQ1PP/RNB1K1NR b KQkq	Fil Açılışı	Fil Açılışı, Lopez Varyantı, Lopez Gambiti
rnbqk2r/pppp1ppp/5n2/2b1p3/4PP2/3P4/PPP3PP/RNBQKBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Clam Varyantı, Radisch Gambiti
rnbqk2r/pppp1ppp/5n2/4P3/1bB2p2/2N5/PPPP2PP/R1BQK1NR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Paulsen Atağı
rnbqk2r/pppp1ppp/5n2/4p3/1b2P1Q1/2N5/PPPP1PPP/R1B1KBNR w KQkq	Viyana Açılışı	Viyana Açılışı, Zhuravlev Karşı Gambiti
rnbqk2r/pppp1ppp/5n2/4p3/1bB1P3/2N5/PPPP1PPP/R1BQK1NR w KQkq	Viyana Açılışı	Viyana Açılışı, Stanley Varyantı, Ters Spanish
rnbqk2r/pppp1ppp/5n2/4p3/1bP5/2N3P1/PP1PPP1P/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, İki At Varyantı, Smyslov Sistemi
rnbqk2r/pppp2pp/4pn2/5p2/1bPP4/6P1/PP2PPBP/RNBQK1NR w KQkq	Hollanda Savunması	Hollanda Savunması, Nimzo-Dutch Varyantı
rnbqk2r/ppppb1pp/4pn2/5p2/2PP4/6P1/PP1BPPBP/RN1QK1NR w KQkq	Hollanda Savunması	Hollanda Savunması, Nimzo-Dutch Varyantı, Alekhine Varyantı
rnbqk2r/ppppb1pp/4pn2/5p2/2PP4/6P1/PP2PPBP/RNBQK1NR w KQkq	Hollanda Savunması	Hollanda Savunması, Klasik Varyant
rnbqk2r/ppppb1pp/4pn2/5p2/2PP4/6PN/PP2PPBP/RNBQK2R b KQkq	Hollanda Savunması	Hollanda Savunması, Klasik Varyant, Blackburne Atağı
rnbqk2r/ppppbppp/3n4/4p2Q/8/1BN5/PPPP1PPP/R1B1K1NR w KQkq	Viyana Açılışı	Viyana Açılışı, Stanley Varyantı, Monster (ret)
rnbqk2r/ppppbppp/4pn2/8/2PP4/5N2/PP1BPPPP/RN1QKB1R w KQkq	Bogo-Hint Savunması	Bogo-Hint Savunması, Retreat Varyantı
rnbqk2r/ppppbppp/5n2/8/2B1Pp2/5N2/PPPP2PP/RNBQK2R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Cunningham Savunması, McCormick Savunması
rnbqk2r/ppppp1bp/5np1/5p2/2PP4/5NP1/PP2PPBP/RNBQK2R b KQkq	Hollanda Savunması	Hollanda Savunması, Leningrad Varyantı
rnbqk2r/ppppppbp/5np1/8/1PPP4/5N2/P3PPPP/RNBQKB1R b KQkq	Şah Hint Savunması	Şah Hint Savunması, Santasiere Varyantı
rnbqk2r/ppppppbp/5np1/8/2P1P3/2N2N2/PP1P1PPP/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Anti-Anti-Grünfeld
rnbqk2r/ppppppbp/5np1/8/2PP4/5NP1/PP2PP1P/RNBQKB1R b KQkq	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı
rnbqk2r/ppppppbp/5np1/8/2PPP3/2N5/PP3PPP/R1BQKBNR b KQkq	Şah Hint Savunması	Şah Hint Savunması, Normal Varyant
rnbqk2r/ppppppbp/5np1/8/3P1B2/4PN2/PPP2PPP/RN1QKB1R b KQkq	Londra Sistemi	Londra Sistemi
rnbqkb1r/1p1pnppp/p3p3/8/2B1P3/2N2N2/PP3PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Taimanov Dizilişi
rnbqkb1r/1p1ppppp/p4n2/2p5/4P3/2P2N2/PP1P1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Venice Sistemi, Barcza Devam Yolu
rnbqkb1r/1p2pppp/p1p2n2/2Pp4/3P4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Chebanenko Varyantı, Advance Sistemi
rnbqkb1r/1p2pppp/p1p2n2/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Chebanenko Varyantı
rnbqkb1r/1p2pppp/p2p1n2/6B1/3NP3/2N5/PPP2PPP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı
rnbqkb1r/1p2pppp/p2p1n2/8/2BNP3/2N5/PPP2PPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Lipnitsky Atağı
rnbqkb1r/1p2pppp/p2p1n2/8/3NP1P1/2N5/PPP2P1P/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Dekker Gambiti
rnbqkb1r/1p2pppp/p2p1n2/8/3NP3/2N1B3/PPP2PPP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, İngiliz Atağı
rnbqkb1r/1p2pppp/p2p1n2/8/3NP3/2N3P1/PPP2P1P/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Zagreb Varyantı
rnbqkb1r/1p2pppp/p2p1n2/8/3NP3/2N4P/PPP2PP1/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Adams Atağı
rnbqkb1r/1p2pppp/p2p1n2/8/3NP3/2N5/PPP1BPPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Opocensky Varyantı
rnbqkb1r/1p2pppp/p2p1n2/8/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı
rnbqkb1r/1p2pppp/p2p1n2/8/3NP3/2N5/PPP2PPP/R1BQKBR1 b Qkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Petronić Atağı
rnbqkb1r/1p2pppp/p2p1n2/8/3NP3/2NB4/PPP2PPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Yates Varyantı
rnbqkb1r/1p2pppp/p2p1n2/8/3NPP2/2N5/PPP3PP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Amsterdam Varyantı
rnbqkb1r/1p2pppp/p2p4/8/3NP1n1/2N1B3/PPP2PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, İngiliz Atağı, Anti-English
rnbqkb1r/1p2pppp/p4n2/2pP4/8/2P2N2/PP1P1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Venice Sistemi, Gambiti Devam Yolu
rnbqkb1r/1p3p1p/p2p1np1/4pNP1/4P3/2N1B3/PPP2P1P/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Gecikmiş Keres Atağı, Perenyi Gambiti
rnbqkb1r/1p3p1p/p2ppnp1/8/2PNP3/3B4/PP3PPP/RNBQ1RK1 w kq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Gipslis Varyantı
rnbqkb1r/1p3ppp/p1p1pn2/3p4/2PP4/2N1PN2/PP3PPP/R1BQKB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Hızlandırılmış Meran Varyantı
rnbqkb1r/1p3ppp/p2ppn2/6B1/3NP3/2N5/PPP2PPP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı
rnbqkb1r/1p3ppp/p2ppn2/6B1/3NPP2/2N5/PPP3PP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı
rnbqkb1r/1p3ppp/p2ppn2/8/2B1P3/2N2N2/PP3PPP/R1BQ1RK1 w kq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Chicago Savunması
rnbqkb1r/1p3ppp/p2ppn2/8/3NP1P1/2N1B3/PPP2P1P/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Gecikmiş Keres Atağı
rnbqkb1r/1p3ppp/p2ppn2/8/3NP3/2N1B3/PPPQ1PPP/R3KB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, İngiliz Atağı, Qd2 ile
rnbqkb1r/1p3ppp/p2ppn2/8/3NP3/2N1BP2/PPP3PP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, İngiliz Atağı, f3 ile
rnbqkb1r/1p3ppp/p2ppn2/8/3NP3/2N5/PPP1BPPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Klasik Varyant
rnbqkb1r/1p3ppp/p3pn2/2p5/2BP4/2N1PN2/PP3PPP/R1BQ1RK1 b kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Ana Devam Yolu
rnbqkb1r/1p3ppp/p3pn2/2p5/2BP4/4PN2/PP2QPPP/RNB2RK1 b kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Alekhine Sistemi
rnbqkb1r/1p3ppp/p3pn2/2p5/2BP4/4PN2/PP3PPP/RNBQ1RK1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Ana Devam Yolu
rnbqkb1r/1p3ppp/p3pn2/2p5/2BPP3/5N2/PP3PPP/RNBQ1RK1 b kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Rus Gambiti
rnbqkb1r/1p3ppp/p3pn2/2p5/P1BP4/4PN2/1P3PPP/RNBQ1RK1 b kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Rubinstein Varyantı
rnbqkb1r/1p3ppp/p4n2/1N1pp1B1/Q1P5/2N5/PP2PPPP/R3KB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Krause Varyantı
rnbqkb1r/1pp1pppp/p4n2/8/2pPP3/2N2N2/PP3PPP/R1BQKB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Bogoljubow Savunması
rnbqkb1r/1pp1pppp/p4n2/8/3Pp3/2N2P2/PPP3PP/R1BQKBNR w KQkq	Reddedilen Blackmar-Diemer Gambiti	Reddedilen Blackmar-Diemer Gambiti, Gedult Savunması
rnbqkb1r/1ppn1ppp/p3p3/3pP1B1/3P4/2N2N2/PPP2PPP/R2QKB1R b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant
rnbqkb1r/1ppn1ppp/p3p3/3pP3/3P4/2N2N2/PPP2PPP/R1BQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Steinitz Varyantı
rnbqkb1r/1ppn1ppp/p3p3/3pP3/3P4/5N2/PPP1NPPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Steinitz Varyantı
rnbqkb1r/1ppn1ppp/p3p3/3pP3/3P4/P1N2N2/1PP2PPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Steinitz Varyantı
rnbqkb1r/1ppp1ppp/p3pn2/1P6/8/8/PBPPPPPP/RN1QKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Queenside Savunması
rnbqkb1r/1ppp1ppp/p3pn2/8/2P5/5NP1/PP1PPP1P/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Romanishin Varyantı
rnbqkb1r/1ppp1ppp/p3pn2/8/2PP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Hint Savunması	Hint Savunması, Dzindzi-Indian Savunması
rnbqkb1r/1ppppppp/p4n2/8/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Hint Savunması	Hint Savunması, Knights Varyantı, Alburt-Miles Varyantı
rnbqkb1r/2p2ppp/p3pn2/1p6/2BP4/2N1PN2/PP3PPP/R1BQK2R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Normal Varyant, .. a6 Sideline
rnbqkb1r/2pp1ppp/p3pn2/1p6/2P5/5NP1/PP1PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Romanishin Gambiti
rnbqkb1r/3ppppp/5n2/1NpP4/1p2P3/8/PP3PPP/R1BQKBNR b KQkq	Benko Gambiti	Benko Gambiti, Zaitsev Varyantı, Nescafe Frappe Atağı
rnbqkb1r/3ppppp/P4n2/2pP4/8/8/PP2PPPP/RNBQKBNR b KQkq	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti, Fully (kabul) Varyantı
rnbqkb1r/3ppppp/p4n2/1PpP4/8/2N5/PP2PPPP/R1BQKBNR b KQkq	Benko Gambiti	Benko Gambiti, Zaitsev Sistemi
rnbqkb1r/3ppppp/p4n2/1PpP4/8/4P3/PP3PPP/RNBQKBNR b KQkq	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti, Modern Varyant
rnbqkb1r/3ppppp/p4n2/1PpP4/8/5P2/PP2P1PP/RNBQKBNR b KQkq	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti, Dlugy Varyantı
rnbqkb1r/3ppppp/p4n2/1PpP4/8/8/PP2PPPP/RNBQKBNR w KQkq	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti
rnbqkb1r/3ppppp/pP3n2/2pP4/8/8/PP2PPPP/RNBQKBNR b KQkq	Kabul Edilen Benko Gambiti	Kabul Edilen Benko Gambiti, Pawn Return Varyantı
rnbqkb1r/4pppp/3p1n2/1NpP4/1pB1P3/8/PP3PPP/R1BQK1NR b KQkq	Benko Gambiti	Benko Gambiti, Nescafe Frappe Atağı
rnbqkb1r/5ppp/p2ppn2/1p4B1/3NPP2/2N5/PPP3PP/R2QKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Najdorf Varyantı, Polugaevsky Varyantı
rnbqkb1r/5ppp/p2ppn2/1p6/3NP3/1BN5/PPP2PPP/R1BQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Sozin Atağı, Flank Varyantı
rnbqkb1r/5ppp/p3pn2/1pp5/2BP4/4PN2/PP2QPPP/RNB2RK1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Alekhine Sistemi
rnbqkb1r/5ppp/p3pn2/1pp5/P2P4/2NBPN2/1P3PPP/R1BQK2R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Meran Varyantı
rnbqkb1r/p1p1pp1p/5np1/1p1P4/2PP4/8/PP3PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Modern Varyant, Wing Gambiti
rnbqkb1r/p1p1pppp/1p3n2/8/3P4/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Ritter Savunması
rnbqkb1r/p1p1pppp/5n2/1p1p4/2PP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Zilbermints Karşı Gambiti
rnbqkb1r/p1p2ppp/1p2pn2/3p4/2P5/5NP1/PP1PPPBP/RNBQ1RK1 b kq	Şah Hint Atağı	Şah Hint Atağı, Yugoslav Varyantı
rnbqkb1r/p1pp1ppp/1p2pn2/1P6/8/8/PBPPPPPP/RN1QKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Queen Indian Varyantı
rnbqkb1r/p1pp1ppp/1p2pn2/8/2P5/2N2N2/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Queen Indian Dizilişi
rnbqkb1r/p1pp1ppp/1p2pn2/8/2PP1B2/5N2/PP2PPPP/RN1QKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Miles Varyantı
rnbqkb1r/p1pp1ppp/1p2pn2/8/2PP4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Kasparov Varyantı
rnbqkb1r/p1pp1ppp/1p2pn2/8/2PP4/4PN2/PP3PPP/RNBQKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Spassky Sistemi
rnbqkb1r/p1pp1ppp/1p2pn2/8/2PP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Vezir Hint Savunması	Vezir Hint Savunması
rnbqkb1r/p1pp1ppp/1p2pn2/8/2PP4/5NP1/PP2PP1P/RNBQKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Fianchetto Varyantı
rnbqkb1r/p1pp1ppp/1p2pn2/8/2PP4/P4N2/1P2PPPP/RNBQKB1R b KQkq	Vezir Hint Savunması	Vezir Hint Savunması, Petrosian Varyantı
rnbqkb1r/p1pp1ppp/1p3n2/4p3/3P4/2P2N2/PP2PPPP/RNBQKB1R w KQkq	Hint Savunması	Hint Savunması, Schnepper Gambiti
rnbqkb1r/p1pp1ppp/5n2/1p2p3/2B1P3/2N5/PPPP1PPP/R1BQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Horwitz Gambiti
rnbqkb1r/p1pp1ppp/5n2/1p4N1/2P1p3/2N5/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Bellon Gambiti
rnbqkb1r/p1ppp1pp/1p3n2/6B1/3Pp3/2N5/PPP2PPP/R2QKBNR w KQkq	Hollanda Savunması	Hollanda Savunması, Staunton Gambiti, Nimzowitsch Varyantı
rnbqkb1r/p1pppp1p/5np1/1p1P4/2P5/8/PP2PPPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Anti-Grünfeld, Adorjan Gambiti
rnbqkb1r/p1pppppp/1p3n2/8/2P5/5N2/PP1PPPPP/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Queen Indian Dizilişi
rnbqkb1r/p1pppppp/1p3n2/8/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Hızlandırılmış Vezir Hint	Hızlandırılmış Vezir Hint
rnbqkb1r/p1pppppp/1p3n2/8/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Sözde Vezir Hint Savunması	Sözde Vezir Hint Savunması
rnbqkb1r/p1pppppp/5n2/1p6/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Pyrenees Gambiti
rnbqkb1r/p1pppppp/5n2/1p6/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Hint Savunması	Hint Savunması, Polonya Varyantı
rnbqkb1r/p1pppppp/5n2/1p6/8/5NP1/PPPPPP1P/RNBQKB1R w KQkq	Şah Hint Atağı	Şah Hint Atağı, Spassky Varyantı
rnbqkb1r/p1pppppp/8/1p1nP3/3P4/8/PPP2PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, O'Sullivan Gambiti
rnbqkb1r/p2n1ppp/1p2p3/2ppP3/3P4/2PB4/PP1N1PPP/R1BQK1NR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Botvinnik Varyantı
rnbqkb1r/p2p1pp1/5n1p/1ppP2B1/8/5N2/PP2PPPP/RN1QKB1R w KQkq	Blumenfeld Karşı Gambiti	Blumenfeld Karşı Gambiti, Spielmann Varyantı
rnbqkb1r/p2p1ppp/1p2pn2/2pP2B1/8/4PN2/PPP2PPP/RN1QKB1R b KQkq	Torre Atağı	Torre Atağı, Klasik Savunma, Petrosian Gambiti
rnbqkb1r/p2p1ppp/4pn2/1ppP2B1/2P5/5N2/PP2PPPP/RN1QKB1R b KQkq	Blumenfeld Karşı Gambiti	Blumenfeld Karşı Gambiti, Duz-Khotimirsky Varyantı
rnbqkb1r/p2p1ppp/4pn2/1ppP4/2P5/5N2/PP2PPPP/RNBQKB1R w KQkq	Blumenfeld Karşı Gambiti	Blumenfeld Karşı Gambiti
rnbqkb1r/p2ppppp/2p2n2/1p6/2PP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Slav Hint	Slav Hint, Kudischewitsch Gambiti
rnbqkb1r/p2ppppp/5n2/1ppP2B1/2P5/8/PP2PPPP/RN1QKBNR b KQkq	Reddedilen Benko Gambiti	Reddedilen Benko Gambiti, Bishop Atağı
rnbqkb1r/p2ppppp/5n2/1ppP4/2P1P3/8/PP3PPP/RNBQKBNR b KQkq	Reddedilen Benko Gambiti	Reddedilen Benko Gambiti, Hjørring Karşı Gambiti
rnbqkb1r/p2ppppp/5n2/1ppP4/2P3P1/8/PP2PP1P/RNBQKBNR b KQkq	Benko Gambiti	Benko Gambiti, Mutkin Karşı Gambiti
rnbqkb1r/p2ppppp/5n2/1ppP4/2P5/5N2/PP2PPPP/RNBQKB1R b KQkq	Reddedilen Benko Gambiti	Reddedilen Benko Gambiti, Ana Devam Yolu
rnbqkb1r/p2ppppp/5n2/1ppP4/2P5/5P2/PP2P1PP/RNBQKBNR b KQkq	Reddedilen Benko Gambiti	Reddedilen Benko Gambiti, Pseudo-Sämisch
rnbqkb1r/p2ppppp/5n2/1ppP4/2P5/8/PP1NPPPP/R1BQKBNR b KQkq	Reddedilen Benko Gambiti	Reddedilen Benko Gambiti, Quiet Devam Yolu
rnbqkb1r/p2ppppp/5n2/1ppP4/2P5/8/PP2PPPP/RNBQKBNR w KQkq	Benko Gambiti	Benko Gambiti
rnbqkb1r/p2ppppp/5n2/1ppP4/8/5N2/PPP1PPPP/RNBQKB1R w KQkq	Hint Savunması	Hint Savunması, Pseudo-Benko
rnbqkb1r/p2ppppp/5n2/1ppP4/P1P5/8/1P2PPPP/RNBQKBNR b KQkq	Reddedilen Benko Gambiti	Reddedilen Benko Gambiti, Sosonko Varyantı
rnbqkb1r/p3pppp/2p2n2/1p2P3/2pP4/2N2N2/PP3PPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Geller Gambiti
rnbqkb1r/p3pppp/5n2/1ppP4/2p1P3/2N5/PP3PPP/R1BQKBNR w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Linares Varyantı
rnbqkb1r/p4p2/2p1p2p/1p1nP1N1/2pP3B/2N5/PP3PPP/R2QKB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Botvinnik Varyantı, Alatortsev Sistemi
rnbqkb1r/p4p2/2p1pP1p/1p2N3/2pP3p/2N5/PP3PPP/R2QKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Botvinnik Varyantı, Ekstrom Varyantı
rnbqkb1r/p4p2/2p1pn1p/1p2P1N1/2pP3B/2N5/PP3PPP/R2QKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Botvinnik Varyantı
rnbqkb1r/p4ppp/2p5/3n4/2B2p2/5N2/PPPP2PP/RNBQK2R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Abbazia Savunması, Ana Devam Yolu
rnbqkb1r/p5pp/4pn2/1Ppp4/8/5N2/PP2PPPP/RNBQKB1R w KQkq	Kabul Edilen Blumenfeld Karşı Gambiti	Kabul Edilen Blumenfeld Karşı Gambiti
rnbqkb1r/pp1n1ppp/4p3/2ppP3/3P1P2/2N2N2/PPP3PP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Steinitz Varyantı
rnbqkb1r/pp1npppp/2p1P3/3p4/3P4/3B4/PPP2PPP/RNBQK1NR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Mieses Atağı, Landau Gambiti
rnbqkb1r/pp1p1ppp/2p2n2/4p3/2B1P3/3P4/PPP2PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Paulsen Savunması
rnbqkb1r/pp1p1ppp/2p2n2/4p3/2P5/2N3P1/PP1PPP1P/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, İki At Varyantı, Keres Varyantı
rnbqkb1r/pp1p1ppp/2p2n2/6N1/2P1p3/2N5/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Adhiban Gambiti
rnbqkb1r/pp1p1ppp/2p2n2/8/2B1Pp2/2N5/PPPP2PP/R1BQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Bogoljubow Savunması
rnbqkb1r/pp1p1ppp/4pn2/2P5/2P5/8/PP2PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Weenink Varyantı
rnbqkb1r/pp1p1ppp/4pn2/2p3B1/3PP3/5N2/PPP2PPP/RN1QKB1R b KQkq	Torre Atağı	Torre Atağı, Wagner Gambiti
rnbqkb1r/pp1p1ppp/4pn2/2p5/2P1P3/2N5/PP1P1PPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Mikenas-Carls, Sicilian
rnbqkb1r/pp1p1ppp/4pn2/2pP4/2P5/8/PP2PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Modern Varyant
rnbqkb1r/pp1p1ppp/4pn2/8/2PN4/8/PP2PPPP/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Anti-Benoni Varyantı, Spielmann Savunması
rnbqkb1r/pp1p1ppp/4pn2/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, French Varyantı, Normal
rnbqkb1r/pp1p1ppp/5n2/2p1p3/2P5/2N2N2/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant
rnbqkb1r/pp1p1ppp/5n2/2pPp3/2P5/8/PP2PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Çek Benoni Savunması
rnbqkb1r/pp1pp1pp/2p2n2/6B1/3Pp3/2N5/PPP2PPP/R2QKBNR w KQkq	Hollanda Savunması	Hollanda Savunması, Staunton Gambiti, Chigorin Varyantı
rnbqkb1r/pp1pp1pp/7n/2p2P2/8/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Double-Dutch Gambiti
rnbqkb1r/pp1ppp1p/2p2np1/8/2P5/5NP1/PP1PPP1P/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Slav Dizilişi
rnbqkb1r/pp1ppppp/1n6/2p1P3/8/1B1P4/PPP2PPP/RNBQK1NR b KQkq	Alekhine Savunması	Alekhine Savunması, Kmoch Varyantı
rnbqkb1r/pp1ppppp/2p2n2/8/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Slav Hint	Slav Hint
rnbqkb1r/pp1ppppp/2p2n2/8/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Hint Savunması	Hint Savunması, Çek-Indian
rnbqkb1r/pp1ppppp/2p2n2/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Masi Varyantı
rnbqkb1r/pp1ppppp/5n2/2p1P3/8/5N2/PPPP1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Nimzowitsch Varyantı, İlerleme Varyantı
rnbqkb1r/pp1ppppp/5n2/2p5/1PP5/5N2/P2PPPPP/RNBQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Napolitano Gambiti
rnbqkb1r/pp1ppppp/5n2/2p5/2P5/2N2N2/PP1PPPPP/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Üç At Varyantı
rnbqkb1r/pp1ppppp/5n2/2p5/2P5/2N3P1/PP1PPP1P/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Fianchetto Varyantı
rnbqkb1r/pp1ppppp/5n2/2p5/2PP4/5N2/PP2PPPP/RNBQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Anti-Benoni Varyantı
rnbqkb1r/pp1ppppp/5n2/2p5/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması
rnbqkb1r/pp1ppppp/5n2/2p5/3P4/2N5/PPP1PPPP/R1BQKBNR w KQkq	Hint Savunması	Hint Savunması, Ters Chigorin Savunması
rnbqkb1r/pp1ppppp/5n2/2p5/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Hint Savunması	Hint Savunması, Spielmann-Indian
rnbqkb1r/pp1ppppp/5n2/2p5/4P3/2N2N2/PPPP1PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Nimzowitsch Varyantı, Kapalı Varyantı
rnbqkb1r/pp1ppppp/5n2/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Nimzowitsch Varyantı
rnbqkb1r/pp1ppppp/5n2/2pP4/8/5N2/PPP1PPPP/RNBQKB1R b KQkq	Benoni Savunması	Benoni Savunması, Benoni-Indian Savunması, Kingside Move Order
rnbqkb1r/pp1ppppp/5n2/2pP4/8/8/PPP1PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Benoni-Indian Savunması
rnbqkb1r/pp1ppppp/5n2/3P4/2p5/5N2/PPP1PPPP/RNBQKB1R w KQkq	Benoni Savunması	Benoni Savunması, Hawk Varyantı
rnbqkb1r/pp1ppppp/5n2/8/3pP3/2P5/PP3PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Reddedilen Smith-Morra Gambiti, Alapin Dizilişi
rnbqkb1r/pp1ppppp/8/2p1P3/8/2n2N2/PPPP1PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Nimzowitsch Varyantı, Değişim Varyantı
rnbqkb1r/pp1ppppp/8/2pP4/2P1n3/8/PP2PPPP/RNBQKBNR w KQkq	Vulture Savunması	Vulture Savunması
rnbqkb1r/pp1ppppp/8/3nP3/3p4/2P5/PP3PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Smith-Morra (ret)
rnbqkb1r/pp2p1pp/5n2/2p2p2/1P1p1P2/5N2/P1PPPNPP/R1BQKB1R b KQkq	Van Geet Açılışı	Van Geet Açılışı, Jendrossek Gambiti
rnbqkb1r/pp2pNp1/2p2n1p/8/3P4/8/PPP2PPP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Alien Gambiti
rnbqkb1r/pp2pp1p/2p2np1/3p4/2P5/1P3N2/PB1PPPPP/RN1QKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Bled Varyantı
rnbqkb1r/pp2pp1p/2p2np1/3p4/2P5/1P3NP1/P2PPP1P/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, g3 ile
rnbqkb1r/pp2pp1p/2p2np1/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Schlechter Varyantı
rnbqkb1r/pp2pp1p/2p2np1/8/2pP4/5NP1/PP2PPBP/RNBQK2R w KQkq	Slav Savunması	Slav Savunması, Modern Devam Yolu
rnbqkb1r/pp2pp1p/2p2p2/8/3P4/8/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Bronstein-Larsen Varyantı
rnbqkb1r/pp2pp1p/2pp1np1/8/3PP3/2N1B2P/PPP2PP1/R2QKBNR b KQkq	Pirc Savunması	Pirc Savunması, 150 Atağı, Sveshnikov-Jansa Atağı
rnbqkb1r/pp2pp1p/2pp1np1/8/3PP3/2N1B3/PPPQ1PPP/R3KBNR b KQkq	Pirc Savunması	Pirc Savunması, 150 Atağı
rnbqkb1r/pp2pp1p/3p1np1/8/3NP3/2N1B3/PPP2PPP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı
rnbqkb1r/pp2pp1p/3p1np1/8/3NP3/2N3P1/PPP2P1P/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Fianchetto Varyantı
rnbqkb1r/pp2pp1p/3p1np1/8/3NP3/2N5/PPP1BPPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Klasik Varyant
rnbqkb1r/pp2pp1p/3p1np1/8/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı
rnbqkb1r/pp2pp1p/3p1np1/8/3NPP2/2N5/PPP3PP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Levenfish Varyantı
rnbqkb1r/pp2pp1p/5np1/3p4/2PP4/2N5/PP3PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı, Fianchetto Savunması
rnbqkb1r/pp2pp1p/5p2/2pP4/4p3/2N5/PPP2PPP/R2QKBNR b KQkq	Richter-Veresov Atağı	Richter-Veresov Atağı, Malich Gambiti
rnbqkb1r/pp2pp1p/6p1/2p3B1/2PPp3/8/PP1QPPPP/R3KBNR w KQkq	Grünfeld Savunması	Grünfeld Savunması, Lundin Varyantı
rnbqkb1r/pp2pp1p/6p1/2pn4/N2P4/5P2/PP2P1PP/R1BQKBNR b KQkq	Grünfeld Savunması	Grünfeld Savunması, Lutikov Varyantı, Murrey Atağı
rnbqkb1r/pp2pppp/2p2n2/3P4/2P5/8/PP1P1PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Panov Transfer
rnbqkb1r/pp2pppp/2p2n2/3P4/3P4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Marshall Savunması, Tan Gambiti
rnbqkb1r/pp2pppp/2p2n2/3P4/8/2N5/PPPP1PPP/R1BQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Scandinavian Varyantı, Geschev Gambiti
rnbqkb1r/pp2pppp/2p2n2/3p2B1/2PP4/5N2/PP2PPPP/RN1QKB1R b KQkq	Slav Savunması	Slav Savunması, Bonet Gambiti
rnbqkb1r/pp2pppp/2p2n2/3p4/2P5/1P3NP1/P2PPP1P/RNBQKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı
rnbqkb1r/pp2pppp/2p2n2/3p4/2P5/4PN2/PPQP1PPP/RNB1KB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Gurevich Sistemi
rnbqkb1r/pp2pppp/2p2n2/3p4/2P5/5NP1/PP1PPPBP/RNBQK2R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, g3 ile
rnbqkb1r/pp2pppp/2p2n2/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Üç At Varyantı
rnbqkb1r/pp2pppp/2p2n2/3p4/2PP4/4PN2/PP3PPP/RNBQKB1R b KQkq	Slav Savunması	Slav Savunması, Quiet Varyantı
rnbqkb1r/pp2pppp/2p2n2/3p4/2PP4/5N2/PP1NPPPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Breyer Varyantı
rnbqkb1r/pp2pppp/2p2n2/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Campomanes Atağı
rnbqkb1r/pp2pppp/2p2n2/8/2QP4/5N2/PP2PPPP/RNB1KB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Mannheim Varyantı
rnbqkb1r/pp2pppp/2p2n2/8/2p5/1P3NP1/P2PPP1P/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, dxc4 ile
rnbqkb1r/pp2pppp/2p2n2/8/2p5/5NP1/PP1PPPBP/RNBQK2R w KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, g3 ile
rnbqkb1r/pp2pppp/2p2n2/8/2pP4/2N1PN2/PP3PPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Alekhine Varyantı
rnbqkb1r/pp2pppp/2p2n2/8/2pP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, İki At Atağı
rnbqkb1r/pp2pppp/2p2n2/8/2pPP3/2N2N2/PP3PPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Geller Gambiti
rnbqkb1r/pp2pppp/2p2n2/8/3P4/2N2N2/PPP2PPP/R1BQKB1R w KQkq	İskandinav Savunması	İskandinav Savunması, Valencian Varyantı, Ilundain Varyantı
rnbqkb1r/pp2pppp/2p2n2/8/3P4/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Ziegler Savunması
rnbqkb1r/pp2pppp/2p2n2/8/3PN3/3B4/PPP2PPP/R1BQK1NR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Alekhine Gambiti
rnbqkb1r/pp2pppp/2p2n2/8/3Pp3/2N2P2/PPP3PP/R1BQKBNR w KQkq	Reddedilen Blackmar-Diemer Gambiti	Reddedilen Blackmar-Diemer Gambiti, O'Kelly Savunması
rnbqkb1r/pp2pppp/2p2n2/8/P1pP4/2N2N2/1P2PPPP/R1BQKB1R b KQkq	Slav Savunması	Slav Savunması, Alapin Varyantı
rnbqkb1r/pp2pppp/2pp1n2/8/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Eski Hint Savunması	Eski Hint Savunması, Çek Varyantı, Nc3 ile
rnbqkb1r/pp2pppp/2pp1n2/8/2PP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Eski Hint Savunması	Eski Hint Savunması, Çek Varyantı, Nf3 ile
rnbqkb1r/pp2pppp/2pp1n2/8/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Çek Savunması	Çek Savunması
rnbqkb1r/pp2pppp/3p1n2/2p5/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Modern Variations, Anti-Qxd4 Move Order
rnbqkb1r/pp2pppp/3p1n2/2pP4/2P5/8/PP2PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Hromádka Sistemi
rnbqkb1r/pp2pppp/3p1n2/8/2BNP3/8/PPP2PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Modern Variations, Ginsberg Gambiti
rnbqkb1r/pp2pppp/3p1n2/8/3NP3/5P2/PPP3PP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Prins Varyantı
rnbqkb1r/pp2pppp/3p1n2/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Modern Variations, Ana Devam Yolu
rnbqkb1r/pp2pppp/3p4/2P5/4n3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Modern Variations, Anti-Qxd4 Move Order (kabul)
rnbqkb1r/pp2pppp/5n2/2Pp4/3P4/8/PP3PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı, Gunderam Atağı
rnbqkb1r/pp2pppp/5n2/2p5/3P4/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Kaulich Savunması
rnbqkb1r/pp2pppp/5n2/2p5/3Pp3/2N2P2/PPP3PP/R1BQKBNR w KQkq	Reddedilen Blackmar-Diemer Gambiti	Reddedilen Blackmar-Diemer Gambiti, Brombacher Karşı Gambiti
rnbqkb1r/pp2pppp/5n2/2p5/3p1P2/1P2PN2/PBPP2PP/RN1QKB1R b KQkq	Bird Açılışı	Bird Açılışı, Thomas Gambiti
rnbqkb1r/pp2pppp/5n2/2pP4/3P4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Austrian Savunması, Gusev Karşı Gambiti
rnbqkb1r/pp2pppp/5n2/2pP4/5P2/8/PPPP2PP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, McDonnell Atağı, Tal Gambiti
rnbqkb1r/pp2pppp/5n2/2pP4/8/2P5/PP1P1PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı, Anti-Alapin Gambiti
rnbqkb1r/pp2pppp/5n2/2pp4/3P1B2/4PN2/PPP2PPP/RN1QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Londra Sistemi
rnbqkb1r/pp2pppp/5n2/2pp4/4P3/1P3N2/PBPP1PPP/RN1QKB1R b KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Norfolk Gambiti
rnbqkb1r/pp2pppp/5n2/2pp4/5P2/4PN2/PPPP2PP/RNBQKB1R w KQkq	Bird Açılışı	Bird Açılışı, Lasker Varyantı
rnbqkb1r/pp2pppp/5n2/3P4/8/8/PP1P1PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Hızlandırılmış Panov Atağı, Modern Varyant
rnbqkb1r/pp2pppp/5n2/3p4/2PP4/2N5/PP3PPP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı
rnbqkb1r/pp2pppp/5n2/3p4/3P4/2N2P2/PP2P1PP/R1BQKBNR b KQkq	Slav Savunması	Slav Savunması, Değişim Varyantı, Boor Atağı
rnbqkb1r/pp2pppp/5n2/3p4/3P4/5N2/PP2PPPP/RNBQKB1R w KQkq	Slav Savunması	Slav Savunması, Değişim Varyantı
rnbqkb1r/pp3p1p/2p1pnp1/3p4/2PP4/4PN2/PP1N1PPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Spielmann Varyantı
rnbqkb1r/pp3p1p/3p1np1/2pP2B1/8/2N2N2/PP2PPPP/R2QKB1R b KQkq	Benoni Savunması	Benoni Savunması, Uhlmann Varyantı
rnbqkb1r/pp3p1p/3p1np1/2pP4/4P3/2N2N2/PP3PPP/R1BQKB1R b KQkq	Benoni Savunması	Benoni Savunması, Klasik Varyant
rnbqkb1r/pp3p1p/3p1np1/2pP4/4PP2/2N5/PP4PP/R1BQKBNR b KQkq	Benoni Savunması	Benoni Savunması, Pawn Storm Varyantı
rnbqkb1r/pp3p1p/3p1np1/2pP4/8/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Benoni Savunması	Benoni Savunması
rnbqkb1r/pp3p1p/3p1np1/2pP4/8/2N2NP1/PP2PP1P/R1BQKB1R b KQkq	Benoni Savunması	Benoni Savunması, Fianchetto Varyantı
rnbqkb1r/pp3p1p/3p1np1/2pP4/8/2N5/PP1NPPPP/R1BQKB1R b KQkq	Benoni Savunması	Benoni Savunması, Knight Tour Varyantı
rnbqkb1r/pp3p1p/3p1np1/2pPp3/2P1P3/2N5/PP3PPP/R1BQKBNR w KQkq	Benoni Savunması	Benoni Savunması, King Indian Sistemi
rnbqkb1r/pp3pp1/2p1pn1p/3p4/2PP3B/2N2N2/PP2PPPP/R2QKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Anti-Moscow Gambiti
rnbqkb1r/pp3ppp/2P2n2/4p3/3P4/8/PPP2PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Kádas Gambiti
rnbqkb1r/pp3ppp/2p1pn2/3p4/2P5/5NP1/PP1PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Catalan Savunması, Semi-Slav Savunması
rnbqkb1r/pp3ppp/2p1pn2/3p4/2PP4/2N1PN2/PP3PPP/R1BQKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Ana Devam Yolu
rnbqkb1r/pp3ppp/2p1pn2/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması
rnbqkb1r/pp3ppp/2p1pn2/3p4/2PP4/4PN2/PP1N1PPP/R1BQKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Quiet Varyantı
rnbqkb1r/pp3ppp/2p1pn2/6B1/2QP4/5N2/PP2PPPP/RN2KB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Traditional Varyantı
rnbqkb1r/pp3ppp/2p1pn2/6B1/2pP4/2N2N2/PP2PPPP/R2QKB1R w KQkq	Semi-Slav Savunması (kabul)	Semi-Slav Savunması (kabul)
rnbqkb1r/pp3ppp/2p1pn2/6B1/2pPP3/2N2N2/PP3PPP/R2QKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Botvinnik Varyantı
rnbqkb1r/pp3ppp/2p1pn2/8/2QP4/5NP1/PP2PP1P/RNB1KB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
rnbqkb1r/pp3ppp/2p1pn2/8/2pP4/5NP1/PP2PPBP/RNBQK2R w KQkq	Catalan Açılışı	Catalan Açılışı, Açık Savunması
rnbqkb1r/pp3ppp/2p1pn2/8/3P4/5N2/PPQ1PPPP/RNB1KB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Mannheim Varyantı
rnbqkb1r/pp3ppp/2p1pn2/8/P1pP4/2N2N2/1P2PPPP/R1BQKB1R w KQkq	Slav Savunması	Slav Savunması, Soultanbeieff Varyantı
rnbqkb1r/pp3ppp/2p2n2/3Pp3/8/2N3P1/PPPP1P1P/R1BQKBNR w KQkq	Viyana Açılışı	Viyana Açılışı, Mieses Varyantı, Erben Gambiti
rnbqkb1r/pp3ppp/2p2n2/3p2B1/3P4/2N5/PP2PPPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Positional Varyantı
rnbqkb1r/pp3ppp/2p2n2/3p2B1/3P4/2N5/PPQ1PPPP/R3KBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Reshevsky Varyantı
rnbqkb1r/pp3ppp/2p2p2/8/2BP4/8/PPP2PPP/R1BQK1NR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Forgacs Varyantı
rnbqkb1r/pp3ppp/2p2p2/8/3P4/8/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Tartakower Varyantı
rnbqkb1r/pp3ppp/3p1n2/1B2p3/3NP3/2N5/PPP2PPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Venice Atağı
rnbqkb1r/pp3ppp/3p1n2/1B2p3/3NP3/5P2/PPP3PP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Prins Varyantı, Venice Atağı
rnbqkb1r/pp3ppp/3p1n2/2pP4/4P3/2N5/PP3PPP/R1BQKBNR b KQkq	Benoni Savunması	Benoni Savunması, King Pawn Devam Yolu
rnbqkb1r/pp3ppp/3ppn2/1B6/3NP3/2N5/PPP2PPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Vitolins Varyantı
rnbqkb1r/pp3ppp/3ppn2/8/2BNP3/2N5/PPP2PPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Sozin Atağı
rnbqkb1r/pp3ppp/3ppn2/8/3NP1P1/2N5/PPP2P1P/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Keres Atağı
rnbqkb1r/pp3ppp/3ppn2/8/3NP3/2N3P1/PPP2P1P/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Fianchetto Varyantı
rnbqkb1r/pp3ppp/3ppn2/8/3NP3/2N5/PPP1BPPP/R1BQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Klasik Varyant
rnbqkb1r/pp3ppp/3ppn2/8/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı
rnbqkb1r/pp3ppp/3ppn2/8/3NPP2/2N5/PPP3PP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Scheveningen Varyantı, Matanovic Atağı
rnbqkb1r/pp3ppp/4p3/2p5/3PP3/2P2N2/P4PPP/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Değişim Varyantı
rnbqkb1r/pp3ppp/4p3/2pn4/3P4/2N1PN2/PP3PPP/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Pillsbury Varyantı
rnbqkb1r/pp3ppp/4p3/2pn4/3P4/2N2NP1/PP2PP1P/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması
rnbqkb1r/pp3ppp/4p3/2pn4/3PP3/2N2N2/PP3PPP/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Değişim Varyantı
rnbqkb1r/pp3ppp/4p3/2pn4/8/2N1PN2/PP1P1PPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması
rnbqkb1r/pp3ppp/4pn2/2p5/2BP4/4PN2/PP3PPP/RNBQ1RK1 b kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Normal Devam Yolu
rnbqkb1r/pp3ppp/4pn2/2p5/2BP4/4PN2/PP3PPP/RNBQK2R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma
rnbqkb1r/pp3ppp/4pn2/2pP2B1/3P4/2N5/PP2PPPP/R2QKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Pseudo-Tarrasch Varyantı
rnbqkb1r/pp3ppp/4pn2/2pP4/3P4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması
rnbqkb1r/pp3ppp/4pn2/2pP4/3P4/8/PPPN1PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Açık Sistemi, Shaposhnikov Gambiti
rnbqkb1r/pp3ppp/4pn2/2pp2B1/2PP4/2N2N2/PP2PPPP/R2QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması, Pillsbury Varyantı
rnbqkb1r/pp3ppp/4pn2/2pp2B1/2PP4/2N5/PP2PPPP/R2QKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Been-Koomen Varyantı
rnbqkb1r/pp3ppp/4pn2/2pp2B1/3P4/4PN2/PPPN1PPP/R2QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
rnbqkb1r/pp3ppp/4pn2/2pp4/2P5/1P2PN2/PB1P1PPP/RN1QKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Wimpy Sistemi
rnbqkb1r/pp3ppp/4pn2/2pp4/2PP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Semi-Tarrasch Savunması
rnbqkb1r/pp3ppp/4pn2/2pp4/3P4/1P1BPN2/P1P2PPP/RNBQK2R b KQkq	Rubinstein Açılışı	Rubinstein Açılışı
rnbqkb1r/pp3ppp/4pn2/2pp4/3P4/1P2PN2/P1PN1PPP/R1BQKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Zukertort Varyantı
rnbqkb1r/pp3ppp/4pn2/2pp4/3P4/2PBPN2/PP3PPP/RNBQK2R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi, Traditional Colle
rnbqkb1r/pp3ppp/4pn2/2pp4/8/3P1NP1/PPP1PPBP/RNBQ1RK1 b kq	Şah Hint Atağı	Şah Hint Atağı, Sicilian Varyantı
rnbqkb1r/pp3ppp/4pn2/3p2B1/2PQ4/2N2N2/PP2PPPP/R3KB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Pseudo-Tarrasch Varyantı, Primitive Pillsbury Varyantı
rnbqkb1r/pp3ppp/4pn2/3p4/2PP4/2N5/PP3PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı
rnbqkb1r/pp3ppp/4pn2/8/2Bp4/4PN2/PP3PPP/RNBQ1RK1 w kq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Klasik Savunma, Steinitz Varyantı, Değişim Varyantı
rnbqkb1r/pp3ppp/5n2/1N1pp3/2P5/8/PP2PPPP/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Anti-Benoni Varyantı, Kasparov-Vaganian Gambiti
rnbqkb1r/pp3ppp/5n2/2ppP3/2p5/2N2N2/PP3PPP/R1BQKB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Gunsberg Savunması, Prianishenmo Gambiti
rnbqkb1r/pp4pp/2p1p3/3p1p2/2PPn3/2NBPN2/PP3PPP/R1BQK2R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Stonewall Savunması
rnbqkb1r/pp4pp/2p1p3/3p1p2/2PPn3/3BPN2/PP1N1PPP/R1BQK2R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Stonewall Varyantı
rnbqkb1r/ppn1pppp/8/2p5/8/2N3P1/PP1PPPBP/R1BQK1NR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Rubinstein Varyantı
rnbqkb1r/ppp1pp1p/1n1p2p1/4P3/2PP1P2/8/PP4PP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Dört Piyon Atağı, Fianchetto Varyantı
rnbqkb1r/ppp1pp1p/1n1p4/4P1p1/2PP1P2/8/PP4PP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Dört Piyon Atağı, Cambridge Gambiti
rnbqkb1r/ppp1pp1p/1n4p1/8/8/2N3P1/PP1PPPBP/R1BQK1NR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Anglo-Grünfeld Varyantı
rnbqkb1r/ppp1pp1p/3p1np1/6B1/3PP3/2N5/PPP2PPP/R2QKBNR b KQkq	Pirc Savunması	Pirc Savunması, Byrne Varyantı
rnbqkb1r/ppp1pp1p/3p1np1/8/2BPP3/2N5/PPP2PPP/R1BQK1NR b KQkq	Pirc Savunması	Pirc Savunması, Kholmov Sistemi
rnbqkb1r/ppp1pp1p/3p1np1/8/3PP3/2N2N2/PPP2PPP/R1BQKB1R b KQkq	Pirc Savunması	Pirc Savunması, Klasik Varyant
rnbqkb1r/ppp1pp1p/3p1np1/8/3PP3/2N3P1/PPP2P1P/R1BQKBNR b KQkq	Pirc Savunması	Pirc Savunması, Sveshnikov Sistemi
rnbqkb1r/ppp1pp1p/3p1np1/8/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Pirc Savunması	Pirc Savunması
rnbqkb1r/ppp1pp1p/3p1np1/8/3PPP2/2N5/PPP3PP/R1BQKBNR b KQkq	Pirc Savunması	Pirc Savunması, Austrian Atağı
rnbqkb1r/ppp1pp1p/3p2p1/3nP3/3P4/5N2/PPP2PPP/RNBQKB1R w KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Alburt Varyantı
rnbqkb1r/ppp1pp1p/3p2p1/4P2n/3P4/8/PPP1BPPP/RNBQK1NR w KQkq	Modern Savunma	Modern Savunma, Norwegian Savunması, Norwegian Gambiti
rnbqkb1r/ppp1pp1p/5np1/3P4/3P4/8/PPP2PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Richter Varyantı
rnbqkb1r/ppp1pp1p/5np1/3p2B1/2PP4/2N5/PP2PPPP/R2QKBNR b KQkq	Grünfeld Savunması	Grünfeld Savunması, Stockholm Varyantı
rnbqkb1r/ppp1pp1p/5np1/3p2B1/3P4/4PN2/PPP2PPP/RN1QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı, Grünfeld Varyantı
rnbqkb1r/ppp1pp1p/5np1/3p2B1/3P4/5N2/PPP1PPPP/RN1QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı, Grünfeld Varyantı
rnbqkb1r/ppp1pp1p/5np1/3p4/2P5/5NP1/PP1PPP1P/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Grünfeld Dizilişi
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP1B2/2N5/PP2PPPP/R2QKBNR b KQkq	Grünfeld Savunması	Grünfeld Savunması, Brinckmann Atağı
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP2P1/2N5/PP2PP1P/R1BQKBNR b KQkq	Grünfeld Savunması	Grünfeld Savunması, Gibbon Gambiti
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP3P/2N5/PP2PPP1/R1BQKBNR b KQkq	Grünfeld Savunması	Grünfeld Savunması, Zaitsev Gambiti
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP4/1QN5/PP2PPPP/R1B1KBNR b KQkq	Grünfeld Savunması	Grünfeld Savunması, Rus Varyantı, Hızlandırılmış Varyantı
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Grünfeld Savunması	Grünfeld Savunması, Üç At Varyantı
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP4/2N2P2/PP2P1PP/R1BQKBNR b KQkq	Grünfeld Savunması	Grünfeld Savunması, Lutikov Varyantı
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Grünfeld Savunması	Grünfeld Savunması
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Nf3 ile
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP4/5P2/PP2P1PP/RNBQKBNR w KQkq	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, Goglidze Atağı
rnbqkb1r/ppp1pp1p/5np1/3p4/2PP4/6P1/PP2PP1P/RNBQKBNR w KQkq	Neo-Grünfeld Savunması	Neo-Grünfeld Savunması, g3 ile
rnbqkb1r/ppp1pp1p/5np1/3p4/3P1B2/2N2N2/PPP1PPPP/R2QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Barry Atağı
rnbqkb1r/ppp1pp1p/5np1/3p4/3P1B2/2N5/PPP1PPPP/R2QKBNR w KQkq	Rapport-Jobava Sistemi	Rapport-Jobava Sistemi
rnbqkb1r/ppp1pp1p/5np1/8/2pP4/4PN2/PP3PPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Smyslov Varyantı
rnbqkb1r/ppp1pp1p/5np1/8/3P4/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Bogoljubow Savunması
rnbqkb1r/ppp1pp1p/6p1/3n4/3P4/2N5/PP2PPPP/R1BQKBNR w KQkq	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı
rnbqkb1r/ppp1pp1p/6p1/3n4/3P4/5N2/PPP2PPP/RNBQKB1R w KQkq	İskandinav Savunması	İskandinav Savunması, Richter Varyantı
rnbqkb1r/ppp1pp1p/6p1/3n4/8/2N2N2/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Anglo-Grünfeld Varyantı
rnbqkb1r/ppp1pp1p/6p1/3n4/N2P4/8/PP2PPPP/R1BQKBNR b KQkq	Grünfeld Savunması	Grünfeld Savunması, Değişim Varyantı, Nadanian Atağı
rnbqkb1r/ppp1pp1p/6p1/8/8/2n3P1/PP1PPPBP/R1BQK1NR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Anglo-Grünfeld Varyantı
rnbqkb1r/ppp1pppp/1n1P4/8/2PP4/8/PP3PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Değişim Varyantı
rnbqkb1r/ppp1pppp/1n1p4/2P1P3/3P4/8/PP3PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Hunt Varyantı
rnbqkb1r/ppp1pppp/1n1p4/4P3/2PP1P2/8/PP4PP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Dört Piyon Atağı
rnbqkb1r/ppp1pppp/1n1p4/4P3/3P4/5N2/PPP2PPP/RNBQKB1R w KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Schmid Varyantı
rnbqkb1r/ppp1pppp/3p1n2/8/2P5/5N2/PP1PPPPP/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Old Indian Dizilişi
rnbqkb1r/ppp1pppp/3p1n2/8/2PP2P1/8/PP2PP1P/RNBQKBNR b KQkq	Eski Hint Savunması	Eski Hint Savunması, Aged Gibbon Gambiti
rnbqkb1r/ppp1pppp/3p1n2/8/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Eski Hint Savunması	Eski Hint Savunması
rnbqkb1r/ppp1pppp/3p1n2/8/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Hint Savunması	Hint Savunması, Wade-Tartakower Savunması
rnbqkb1r/ppp1pppp/3p1n2/8/3PP3/2N5/PPP1BP1P/R1BQK1NR b KQkq	Hint Savunması	Hint Savunması, Gibbins-Weidenhagen Gambiti, Stummer Gambiti
rnbqkb1r/ppp1pppp/3p1n2/8/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Pirc Savunması	Pirc Savunması, Roscher Gambiti
rnbqkb1r/ppp1pppp/3p1n2/8/3PP3/5P2/PPP3PP/RNBQKBNR b KQkq	Aslan Savunması	Aslan Savunması, Lion Jaw
rnbqkb1r/ppp1pppp/3p1n2/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Pirc Savunması	Pirc Savunması
rnbqkb1r/ppp1pppp/3p4/2P1P1B1/8/2P5/PP3PPP/R2QKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Hunt Varyantı, Matsukevich Gambiti
rnbqkb1r/ppp1pppp/3p4/3nP3/2BP4/8/PPP2PPP/RNBQK1NR b KQkq	Alekhine Savunması	Alekhine Savunması, Balogh Varyantı
rnbqkb1r/ppp1pppp/3p4/3nP3/2PP4/8/PP3PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması
rnbqkb1r/ppp1pppp/3p4/3nP3/3P4/5N2/PPP2PPP/RNBQKB1R b KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant
rnbqkb1r/ppp1pppp/3p4/3nP3/3P4/8/PPP2PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması
rnbqkb1r/ppp1pppp/5n2/3P4/3P4/8/PPP2PPP/RNBQKBNR b KQkq	İskandinav Savunması	İskandinav Savunması, Modern Varyant
rnbqkb1r/ppp1pppp/5n2/3P4/5P2/8/PPPP2PP/RNBQKBNR w KQkq	Rat Savunması	Rat Savunması, Fuller Gambiti
rnbqkb1r/ppp1pppp/5n2/3P4/8/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Scandinavian Savunması, Schulz Gambiti
rnbqkb1r/ppp1pppp/5n2/3P4/8/8/PPPP1PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Modern Varyant
rnbqkb1r/ppp1pppp/5n2/3p2B1/3P4/2N5/PPP1PPPP/R2QKBNR b KQkq	Richter-Veresov Atağı	Richter-Veresov Atağı
rnbqkb1r/ppp1pppp/5n2/3p2B1/3P4/5N2/PPP1PPPP/RN1QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı
rnbqkb1r/ppp1pppp/5n2/3p4/1P6/5N2/PBPPPPPP/RN1QKB1R b KQkq	Polonya Açılışı	Polonya Açılışı, d5 ile
rnbqkb1r/ppp1pppp/5n2/3p4/2P5/2N5/PP1PPPPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Grünfeld Savunması
rnbqkb1r/ppp1pppp/5n2/3p4/2P5/5N2/PP1PPPPP/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, İskandinav Savunması
rnbqkb1r/ppp1pppp/5n2/3p4/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Marshall Savunması
rnbqkb1r/ppp1pppp/5n2/3p4/3P1B2/2N5/PPP1PPPP/R2QKBNR b KQkq	Rapport-Jobava Sistemi	Rapport-Jobava Sistemi
rnbqkb1r/ppp1pppp/5n2/3p4/3P1B2/5N2/PPP1PPPP/RN1QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Londra Sistemi
rnbqkb1r/ppp1pppp/5n2/3p4/3P2P1/5P2/PPP1P2P/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Gedult Atağı
rnbqkb1r/ppp1pppp/5n2/3p4/3P4/2N2P2/PPP1P1PP/R1BQKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Veresov, Richter Atağı
rnbqkb1r/ppp1pppp/5n2/3p4/3P4/2N5/PPP1PPPP/R1BQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı
rnbqkb1r/ppp1pppp/5n2/3p4/3P4/2NQ4/PPP1PPPP/R1B1KBNR b KQkq	Amazon Atağı	Amazon Atağı, Siberian Atağı
rnbqkb1r/ppp1pppp/5n2/3p4/3P4/3BP3/PPP2PPP/RNBQK1NR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Stonewall Atağı
rnbqkb1r/ppp1pppp/5n2/3p4/3P4/4P3/PPP2PPP/RNBQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı
rnbqkb1r/ppp1pppp/5n2/3p4/3P4/4PN2/PPP2PPP/RNBQKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi
rnbqkb1r/ppp1pppp/5n2/3p4/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Simetrik Varyant
rnbqkb1r/ppp1pppp/5n2/3p4/3P4/5NP1/PPP1PP1P/RNBQKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Simetrik Varyant, Pseudo-Catalan
rnbqkb1r/ppp1pppp/5n2/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Hübsch Gambiti
rnbqkb1r/ppp1pppp/5n2/3p4/3PP3/5P2/PPP3PP/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Paleface Atağı, Blackmar-Diemer Gambiti Deferred
rnbqkb1r/ppp1pppp/5n2/3p4/4P3/2N5/PPPP1PPP/R1BQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Scandinavian Varyantı
rnbqkb1r/ppp1pppp/5n2/3p4/8/2NP2P1/PPP1PP1P/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Venezolana Varyantı
rnbqkb1r/ppp1pppp/5n2/3p4/8/5NP1/PPPPPP1P/RNBQKB1R w KQkq	Şah Hint Atağı	Şah Hint Atağı
rnbqkb1r/ppp1pppp/5n2/6B1/3Pp3/2N5/PPP2PPP/R2QKBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, von Popiel Gambiti
rnbqkb1r/ppp1pppp/5n2/6B1/4p3/2NP4/PPP2PPP/R2QKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Scandinavian Varyantı, Myers Gambiti
rnbqkb1r/ppp1pppp/5n2/8/2pP4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Showalter Varyantı
rnbqkb1r/ppp1pppp/5n2/8/2pP4/4PN2/PP3PPP/RNBQKB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Normal Varyant
rnbqkb1r/ppp1pppp/5n2/8/2pP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti
rnbqkb1r/ppp1pppp/5n2/8/2pPP3/8/PP3PPP/RNBQKBNR w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Central Varyantı, Alekhine Sistemi
rnbqkb1r/ppp1pppp/5n2/8/3P4/2N1pP2/PPP3PP/R1BQKBNR w KQkq	Reddedilen Blackmar-Diemer Gambiti	Reddedilen Blackmar-Diemer Gambiti, Langeheinicke Savunması
rnbqkb1r/ppp1pppp/5n2/8/3P4/2N2Q2/PPP3PP/R1B1KBNR b KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Ryder Gambiti
rnbqkb1r/ppp1pppp/5n2/8/3P4/2N2p2/PPP3PP/R1BQKBNR w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti
rnbqkb1r/ppp1pppp/5n2/8/3Pp3/2N1B3/PPP2PPP/R2QKBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Rasa-Studier Gambiti
rnbqkb1r/ppp1pppp/5n2/8/3Pp3/2N5/PPP2PPP/R1BQKBNR w KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti
rnbqkb1r/ppp1pppp/5n2/8/4pP2/2N5/PPPPN1PP/R1BQKB1R b KQkq	Bird Açılışı	Bird Açılışı, Williams-Zilbermints Gambiti
rnbqkb1r/ppp1pppp/5n2/8/4pP2/2N5/PPPPQ1PP/R1B1KBNR b KQkq	Bird Açılışı	Bird Açılışı, Williams Gambiti
rnbqkb1r/ppp1pppp/5n2/8/Q1pP4/5N2/PP2PPPP/RNB1KB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Mannheim Varyantı
rnbqkb1r/ppp1pppp/8/3n4/3P4/8/PPP2PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Marshall Varyantı
rnbqkb1r/ppp1pppp/8/3n4/8/2N2N2/PP1PPPPP/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Anglo-Grünfeld Varyantı
rnbqkb1r/ppp1pppp/8/3n4/8/5N2/PP1PPPPP/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, İskandinav Savunması, Değişim Varyantı
rnbqkb1r/ppp1pppp/8/3np3/3P4/5N2/PPP2PPP/RNBQKB1R w KQkq	Alekhine Savunması	Alekhine Savunması, Modern Varyant, Larsen Varyantı
rnbqkb1r/ppp1pppp/8/3p2B1/3Pn3/2N5/PPP1PPPP/R2QKBNR w KQkq	Richter-Veresov Atağı	Richter-Veresov Atağı, Boyce Savunması
rnbqkb1r/ppp1pppp/8/3p2B1/3Pn3/5N2/PPP1PPPP/RN1QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Torre Atağı, Gossip Varyantı
rnbqkb1r/ppp1pppp/8/8/1nPP4/8/PP3PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Kiel Varyantı
rnbqkb1r/ppp2Npp/3p1n2/8/4P3/8/PPPP1PPP/RNBQKB1R b KQkq	Petrov Savunması	Petrov Savunması, Cochrane Gambiti
rnbqkb1r/ppp2p1p/5n2/3p4/4PpNP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Berlin Savunması, de Riviere Varyantı
rnbqkb1r/ppp2p1p/5n2/3pN3/3PPBpP/8/PPP3P1/RN1QKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Brentano Savunması
rnbqkb1r/ppp2p1p/8/3pN3/3PnBpP/8/PPPN2P1/R2QKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Brentano Savunması, Caro Varyantı
rnbqkb1r/ppp2pp1/4pn1p/3p2B1/2PP4/5N2/PP2PPPP/RN1QKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Capablanca Varyantı
rnbqkb1r/ppp2ppp/3P1n2/8/8/8/PPPPP1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, From Gambiti, Langheld Gambiti
rnbqkb1r/ppp2ppp/3p1n2/4N3/4P3/8/PPPP1PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması
rnbqkb1r/ppp2ppp/3p1n2/4P3/4P3/5N2/PPP2PPP/RNBQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Nimzowitsch Varyantı
rnbqkb1r/ppp2ppp/3p1n2/4p1N1/3PP3/8/PPP2PPP/RNBQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Nimzowitsch, Locock Varyantı
rnbqkb1r/ppp2ppp/3p1n2/4p3/2BPP3/5N2/PPP2PPP/RNBQK2R b KQkq	Philidor Savunması	Philidor Savunması, Nimzowitsch Varyantı, Klein Varyantı
rnbqkb1r/ppp2ppp/3p1n2/4p3/2PP4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Eski Hint Savunması	Eski Hint Savunması, İki At Varyantı
rnbqkb1r/ppp2ppp/3p1n2/4p3/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Eski Hint Savunması	Eski Hint Savunması, Ukrainian Varyantı
rnbqkb1r/ppp2ppp/3p1n2/4p3/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Philidor Savunması	Philidor Savunması, Nimzowitsch Varyantı
rnbqkb1r/ppp2ppp/3p1n2/8/2N1P3/8/PPPP1PPP/RNBQKB1R b KQkq	Petrov Savunması	Petrov Savunması, Paulsen Atağı
rnbqkb1r/ppp2ppp/3p1n2/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Philidor Savunması	Philidor Savunması, Değişim Varyantı
rnbqkb1r/ppp2ppp/3p1n2/8/3P4/5N2/PPP2PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması, Klasik Atak, Kapalı Varyantı
rnbqkb1r/ppp2ppp/3p1n2/8/3PPp2/3B1N2/PPP3PP/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Fischer Savunması, Spanish Varyantı
rnbqkb1r/ppp2ppp/3p1n2/8/4P3/3N4/PPPP1PPP/RNBQKB1R b KQkq	Petrov Savunması	Petrov Savunması, Karklins-Martinovsky Varyantı
rnbqkb1r/ppp2ppp/3p1n2/8/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq	Petrov Savunması	Petrov Savunması
rnbqkb1r/ppp2ppp/3p4/2PBP3/8/8/PP1P1PPP/R1BQK1NR b KQkq	Alekhine Savunması	Alekhine Savunması, Hunt Varyantı, Mikenas Gambiti
rnbqkb1r/ppp2ppp/3p4/3QP3/4n3/5N2/PPP2PPP/RNB1KB1R b KQkq	Philidor Savunması	Philidor Savunması, Nimzowitsch Varyantı, Rellstab Varyantı
rnbqkb1r/ppp2ppp/3p4/4P3/2P1P1n1/8/PP3PPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti, Ana Devam Yolu, Alekhine Varyantı, Tartakower Savunması
rnbqkb1r/ppp2ppp/3p4/4P3/4n3/5N2/PPPN1PPP/R1BQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Nimzowitsch Varyantı, Sokolsky Varyantı
rnbqkb1r/ppp2ppp/3p4/8/2P1n3/5N2/PP1P1PPP/RNBQKB1R b KQkq	Petrov Savunması	Petrov Savunması, Kaufmann Atağı
rnbqkb1r/ppp2ppp/3p4/8/3Pn3/5N2/PPP2PPP/RNBQKB1R b KQkq	Petrov Savunması	Petrov Savunması, Klasik Atak
rnbqkb1r/ppp2ppp/3p4/8/4n3/2N2N2/PPPP1PPP/R1BQKB1R b KQkq	Petrov Savunması	Petrov Savunması, Nimzowitsch Atağı
rnbqkb1r/ppp2ppp/3p4/8/4n3/3B1N2/PPPP1PPP/RNBQK2R b KQkq	Petrov Savunması	Petrov Savunması, Millennium Atağı
rnbqkb1r/ppp2ppp/3p4/8/4n3/3P1N2/PPP2PPP/RNBQKB1R b KQkq	Petrov Savunması	Petrov Savunması, French Atağı
rnbqkb1r/ppp2ppp/3p4/8/4n3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması
rnbqkb1r/ppp2ppp/3p4/8/4n3/5N2/PPPPQPPP/RNB1KB1R b KQkq	Petrov Savunması	Petrov Savunması, Cozio Atağı
rnbqkb1r/ppp2ppp/3pp3/2PnP3/2B5/2N5/PP1P1PPP/R1BQK1NR w KQkq	Alekhine Savunması	Alekhine Savunması, İki Piyon Atağı, Mikenas Varyantı
rnbqkb1r/ppp2ppp/4pn2/1P1p4/8/4P3/PBPP1PPP/RN1QKBNR b KQkq	Polonya Açılışı	Polonya Açılışı, Schiffler-Sokolsky Varyantı
rnbqkb1r/ppp2ppp/4pn2/3P4/2P5/8/PP1P1PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Icelandic-Palme Gambiti
rnbqkb1r/ppp2ppp/4pn2/3P4/3P4/2N5/PP2PPPP/R1BQKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı
rnbqkb1r/ppp2ppp/4pn2/3P4/3P4/2N5/PPP2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Gecikmiş Değişim Varyantı
rnbqkb1r/ppp2ppp/4pn2/3p2B1/2PP4/2N5/PP2PPPP/R2QKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Modern Varyant
rnbqkb1r/ppp2ppp/4pn2/3p2B1/2PP4/5N2/PP2PPPP/RN1QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Traditional Varyantı
rnbqkb1r/ppp2ppp/4pn2/3p2B1/3P4/2N2N2/PPP1PPPP/R2QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Veresov Atağı, Klasik Savunma
rnbqkb1r/ppp2ppp/4pn2/3p2B1/3PP3/2N5/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik, 4. Bg5
rnbqkb1r/ppp2ppp/4pn2/3p4/2P5/5NP1/PP1PPP1P/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Neo-Catalan
rnbqkb1r/ppp2ppp/4pn2/3p4/2PP1B2/2N5/PP2PPPP/R2QKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Harrwitz Atağı
rnbqkb1r/ppp2ppp/4pn2/3p4/2PP4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Üç At Varyantı
rnbqkb1r/ppp2ppp/4pn2/3p4/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Normal Savunması
rnbqkb1r/ppp2ppp/4pn2/3p4/2PP4/6P1/PP2PP1P/RNBQKBNR w KQkq	Catalan Açılışı	Catalan Açılışı
rnbqkb1r/ppp2ppp/4pn2/3p4/2PP4/6P1/PP2PPBP/RNBQK1NR b KQkq	Catalan Açılışı	Catalan Açılışı, Açık Savunması
rnbqkb1r/ppp2ppp/4pn2/3p4/3P1B2/2N5/PPP1PPPP/R2QKBNR w KQkq	Rapport-Jobava Sistemi	Rapport-Jobava Sistemi
rnbqkb1r/ppp2ppp/4pn2/3p4/3P1B2/5N2/PPP1PPPP/RN1QKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Londra Sistemi, e6 ile
rnbqkb1r/ppp2ppp/4pn2/3p4/3P4/1P2PN2/P1P2PPP/RNBQKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi
rnbqkb1r/ppp2ppp/4pn2/3p4/3P4/3BPN2/PPP2PPP/RNBQK2R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi
rnbqkb1r/ppp2ppp/4pn2/3p4/3P4/4PN2/PPP2PPP/RNBQKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Colle Sistemi
rnbqkb1r/ppp2ppp/4pn2/3p4/3PP3/2N1B3/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Henneberger Varyantı
rnbqkb1r/ppp2ppp/4pn2/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant
rnbqkb1r/ppp2ppp/4pn2/3p4/3PP3/2NB4/PPP2PPP/R1BQK1NR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Swiss Varyantı
rnbqkb1r/ppp2ppp/4pn2/3p4/3PP3/8/PPPN1PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Kapalı Varyantı
rnbqkb1r/ppp2ppp/4pn2/3p4/8/5NP1/PPPPPPBP/RNBQK2R w KQkq	Şah Hint Atağı	Şah Hint Atağı, e6 ile
rnbqkb1r/ppp2ppp/4pn2/3pP3/2P5/2N5/PP1P1PPP/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Mikenas-Carls Varyantı
rnbqkb1r/ppp2ppp/4pn2/3pP3/3P4/2N5/PPP2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Steinitz Varyantı
rnbqkb1r/ppp2ppp/4pn2/6B1/2pP4/2N2N2/PP2PPPP/R2QKB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti
rnbqkb1r/ppp2ppp/4pn2/6B1/3Pp3/2N5/PPP2PPP/R2QKBNR w KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Burn Varyantı
rnbqkb1r/ppp2ppp/4pn2/8/2p5/5NP1/PP1PPPBP/RNBQK2R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Catalan Savunması (kabul)
rnbqkb1r/ppp2ppp/4pn2/8/2pP4/2N1PN2/PP3PPP/R1BQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Vienna Varyantı, Quiet Varyantı
rnbqkb1r/ppp2ppp/4pn2/8/2pP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Üç At, Vienna Varyantı
rnbqkb1r/ppp2ppp/4pn2/8/2pP4/4PN2/PP3PPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Normal Varyant, Traditional Sistemi
rnbqkb1r/ppp2ppp/4pn2/8/2pP4/5NP1/PP2PPBP/RNBQK2R b KQkq	Catalan Açılışı	Catalan Açılışı, Açık Savunması
rnbqkb1r/ppp2ppp/4pn2/8/2pP4/6P1/PP2PPBP/RNBQK1NR w KQkq	Catalan Açılışı	Catalan Açılışı, Açık Savunması
rnbqkb1r/ppp2ppp/4pn2/8/2pPP3/2N2N2/PP3PPP/R1BQKB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti
rnbqkb1r/ppp2ppp/4pn2/8/3P4/2N2N2/PPP3PP/R1BQKB1R w KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Euwe Savunması
rnbqkb1r/ppp2ppp/4pn2/8/3P4/2NB1N2/PPP3PP/R1BQK2R b KQkq	Kabul Edilen Blackmar-Diemer Gambiti	Kabul Edilen Blackmar-Diemer Gambiti, Euwe Savunması, Duthilleul Gambiti
rnbqkb1r/ppp2ppp/4pn2/8/3PP3/2N5/PPP3PP/R1BQKBNR b KQkq	Reddedilen Blackmar-Diemer Gambiti	Reddedilen Blackmar-Diemer Gambiti, Weinsbach Savunması, Pfrang Gambiti
rnbqkb1r/ppp2ppp/4pn2/8/3Pp3/2N2P2/PPP3PP/R1BQKBNR w KQkq	Reddedilen Blackmar-Diemer Gambiti	Reddedilen Blackmar-Diemer Gambiti, Weinsbach Savunması
rnbqkb1r/ppp2ppp/5n2/3B4/4Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Bledow Karşı Gambiti
rnbqkb1r/ppp2ppp/5n2/3P4/4PP2/8/PPP3PP/RNBQKBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Kabul Edilen Charousek Gambiti
rnbqkb1r/ppp2ppp/5n2/3P4/4pP2/2N5/PPPPQ1PP/R1B1KBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Rubinstein Varyantı
rnbqkb1r/ppp2ppp/5n2/3P4/4pP2/3P4/PPP1Q1PP/RNB1KBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Charousek Gambiti, Old Devam Yolu
rnbqkb1r/ppp2ppp/5n2/3P4/4pP2/3P4/PPPN2PP/R1BQKBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Charousek Gambiti, Keres Varyantı
rnbqkb1r/ppp2ppp/5n2/3P4/5p2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Abbazia Savunması
rnbqkb1r/ppp2ppp/5n2/3p2B1/3P4/2N5/PP2PPPP/R2QKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Değişim Varyantı, Positional Varyantı
rnbqkb1r/ppp2ppp/5n2/3p2B1/3P4/2N5/PPP2PPP/R2QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Değişim Varyantı, Svenonius Varyantı
rnbqkb1r/ppp2ppp/5n2/3pp2Q/8/2N1P3/PPPP1PPP/R1B1KBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Liebig Gambiti
rnbqkb1r/ppp2ppp/5n2/3pp3/2P5/2N3P1/PP1PPP1P/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, İki At Varyantı, Ters Ejderha
rnbqkb1r/ppp2ppp/5n2/3pp3/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması, Modern Atak, Simetrik Varyant
rnbqkb1r/ppp2ppp/5n2/3pp3/4PP2/2N5/PPPP2PP/R1BQKBNR w KQkq	Viyana Açılışı	Viyana Açılışı, Viyana Gambiti, Ana Devam Yolu
rnbqkb1r/ppp2ppp/5n2/3pp3/4PP2/2NP4/PPP3PP/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Viyana Gambiti, Steinitz Varyantı
rnbqkb1r/ppp2ppp/5n2/4p3/3Pp3/2N2P2/PPP3PP/R1BQKBNR w KQkq	Reddedilen Blackmar-Diemer Gambiti	Reddedilen Blackmar-Diemer Gambiti, Elbert Karşı Gambiti
rnbqkb1r/ppp2ppp/8/3P4/4nP2/8/PPP1Q1PP/RNB1KBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Charousek Gambiti
rnbqkb1r/ppp2ppp/8/3pP3/4n3/2N2Q2/PPPP2PP/R1B1KBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Viyana Gambiti, Paulsen Atağı
rnbqkb1r/ppp2ppp/8/3pP3/4n3/2NP4/PPP3PP/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Viyana Gambiti, Modern Varyant
rnbqkb1r/ppp2ppp/8/3pp3/2B1n3/2N2N2/PPPP1PPP/R1BQK2R w KQkq	Fil Açılışı	Fil Açılışı, Boden-Kieseritzky Gambiti, Lichtenhein Savunması
rnbqkb1r/ppp3pN/3p3n/5p2/2BpP3/8/PPP2PPP/RNBQK2R b KQkq	Philidor Savunması	Philidor Savunması, Lopez Karşı Gambiti, Jaenisch Varyantı
rnbqkb1r/ppp3pp/4pn2/3p1p2/2PP4/5NP1/PP2PPBP/RNBQK2R b KQkq	Hollanda Savunması	Hollanda Savunması, Klasik Varyant
rnbqkb1r/ppp3pp/8/3pPp2/3Pn3/2N2Q2/PPP3PP/R1B1KBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Heyde Varyantı
rnbqkb1r/ppp3pp/8/3pPp2/4n3/2N2Q2/PPPP2PP/R1B1KBNR w KQkq	Viyana Açılışı	Viyana Açılışı, Viyana Gambiti, Bardeleben Varyantı
rnbqkb1r/pppn1ppp/4p3/3pP3/3P1P2/8/PPPN2PP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Pawn Center Varyantı
rnbqkb1r/pppn1ppp/4p3/3pP3/3P2Q1/2N5/PPP2PPP/R1B1KBNR b KQkq	Fransız Savunması	Fransız Savunması, Steinitz Varyantı, Gledhill Atağı
rnbqkb1r/pppn1ppp/4p3/3pP3/3P4/8/PPP1NPPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Klasik Varyant, Shirov-Anand Varyantı
rnbqkb1r/pppnpppp/4P3/3p4/8/2N5/PPPP1PPP/R1BQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Spielmann Gambiti
rnbqkb1r/pppp1p1p/5n2/4N3/3PPppP/8/PPP3P1/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Berlin Savunması, Rubinstein Varyantı
rnbqkb1r/pppp1p1p/5n2/4N3/4PppP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Berlin Savunması
rnbqkb1r/pppp1p1p/5n2/6N1/4PppP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Allgaier, Schlechter Savunması
rnbqkb1r/pppp1p1p/5np1/4p3/2P5/2N3P1/PP1PPP1P/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, İki At Varyantı, Fianchetto Devam Yolu
rnbqkb1r/pppp1p1p/5np1/4p3/2PP4/5P2/PP2P1PP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Anti-Grünfeld, Alekhine Varyantı, Leko Gambiti
rnbqkb1r/pppp1pp1/4pn1p/6B1/3P4/5N2/PPP1PPPP/RN1QKB1R w KQkq	Torre Atağı	Torre Atağı, Klasik Savunma, Nimzowitsch Varyantı
rnbqkb1r/pppp1ppp/4p3/2PnP3/2B5/2N5/PP1P1PPP/R1BQK1NR b KQkq	Alekhine Savunması	Alekhine Savunması, Hunt Varyantı, Lasker Simul Gambiti
rnbqkb1r/pppp1ppp/4p3/4P3/3Pn3/8/PPP2PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Mokele Mbembe, Vavra Savunması
rnbqkb1r/pppp1ppp/4p3/8/2PPn3/5N2/PP2PPPP/RNBQKB1R w KQkq	Hint Savunması	Hint Savunması, Döry Indian
rnbqkb1r/pppp1ppp/4pn2/6B1/2PP4/8/PP2PPPP/RN1QKBNR b KQkq	Hint Savunması	Hint Savunması, Seirawan Atağı
rnbqkb1r/pppp1ppp/4pn2/6B1/3P4/5N2/PPP1PPPP/RN1QKB1R b KQkq	Torre Atağı	Torre Atağı, Klasik Savunma
rnbqkb1r/pppp1ppp/4pn2/6B1/3P4/8/PPP1PPPP/RN1QKBNR w KQkq	Trompowsky Atağı	Trompowsky Atağı, Klasik Savunma
rnbqkb1r/pppp1ppp/4pn2/6B1/3PP3/8/PPP2PPP/RN1QKBNR b KQkq	Trompowsky Atağı	Trompowsky Atağı, Klasik Savunma, Big Center Varyantı
rnbqkb1r/pppp1ppp/4pn2/8/2P1P3/2N5/PP1P1PPP/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Mikenas-Carls Varyantı
rnbqkb1r/pppp1ppp/4pn2/8/2P5/2N5/PP1PPPPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Hedgehog Sistemi
rnbqkb1r/pppp1ppp/4pn2/8/2PP2P1/8/PP2PP1P/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Devin Gambiti
rnbqkb1r/pppp1ppp/4pn2/8/2PP4/1Q6/PP2PPPP/RNB1KBNR b KQkq	Hint Savunması	Hint Savunması
rnbqkb1r/pppp1ppp/4pn2/8/2PP4/5N2/PP2PPPP/RNBQKB1R b KQkq	Hint Savunması	Hint Savunması, Anti-Nimzo-Indian
rnbqkb1r/pppp1ppp/4pn2/8/2PP4/6P1/PP2PP1P/RNBQKBNR b KQkq	Catalan Açılışı	Catalan Açılışı
rnbqkb1r/pppp1ppp/4pn2/8/3P1B2/5N2/PPP1PPPP/RN1QKB1R b KQkq	Hint Savunması	Hint Savunması, Londra Sistemi
rnbqkb1r/pppp1ppp/4pn2/8/3P4/4PN2/PPP2PPP/RNBQKB1R b KQkq	Yusupov-Rubinstein Sistemi	Yusupov-Rubinstein Sistemi
rnbqkb1r/pppp1ppp/4pn2/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Mediterranean Savunması
rnbqkb1r/pppp1ppp/5n2/1B2p3/3PP3/8/PPP2PPP/RNBQK1NR b KQkq	Portekiz Açılışı	Portekiz Açılışı, Portekiz Gambiti
rnbqkb1r/pppp1ppp/5n2/4N3/4P3/8/PPPP1PPP/RNBQKB1R b KQkq	Petrov Savunması	Petrov Savunması
rnbqkb1r/pppp1ppp/5n2/4P3/2P5/8/PP2PPPP/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti
rnbqkb1r/pppp1ppp/5n2/4p2Q/4P3/8/PPPP1PPP/RNB1KBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Wayward Queen Atağı, Kiddie Karşı Gambiti
rnbqkb1r/pppp1ppp/5n2/4p3/2B1P3/2N5/PPPP1PPP/R1BQK1NR b KQkq	Viyana Açılışı	Viyana Açılışı, Stanley Varyantı
rnbqkb1r/pppp1ppp/5n2/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R b KQkq	Petrov Savunması	Petrov Savunması, Italian Varyantı
rnbqkb1r/pppp1ppp/5n2/4p3/2B1P3/5P2/PPPP2PP/RNBQK1NR b KQkq	Barnes Açılışı	Barnes Açılışı, Walkerling
rnbqkb1r/pppp1ppp/5n2/4p3/2B1P3/8/PPPP1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Berlin Savunması
rnbqkb1r/pppp1ppp/5n2/4p3/2B1PP2/8/PPPP2PP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Berlin Savunması, Greco Gambiti
rnbqkb1r/pppp1ppp/5n2/4p3/2BPP3/8/PPP2PPP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Ponziani Gambiti
rnbqkb1r/pppp1ppp/5n2/4p3/2P2P2/2N5/PP1PP1PP/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English, Mazedonisch
rnbqkb1r/pppp1ppp/5n2/4p3/2P5/2N3P1/PP1PPP1P/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Carls-Bremen Sistemi
rnbqkb1r/pppp1ppp/5n2/4p3/2P5/2N5/PP1PPPPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, İki At Varyantı
rnbqkb1r/pppp1ppp/5n2/4p3/2PP4/6P1/PP2PP1P/RNBQKBNR w KQkq	Catalan Açılışı	Catalan Açılışı, Macar Gambiti
rnbqkb1r/pppp1ppp/5n2/4p3/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Budapest Gambiti
rnbqkb1r/pppp1ppp/5n2/4p3/3P2P1/8/PPP1PP1P/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Gibbins-Weidenhagen Gambiti, Oshima Savunması
rnbqkb1r/pppp1ppp/5n2/4p3/3P4/2N5/PPP1PPPP/R1BQKBNR w KQkq	Hint Savunması	Hint Savunması, Maddigan Gambiti
rnbqkb1r/pppp1ppp/5n2/4p3/3P4/8/PPPNPPPP/R1BQKBNR w KQkq	Hint Savunması	Hint Savunması, Lazard Gambiti
rnbqkb1r/pppp1ppp/5n2/4p3/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Petrov Savunması	Petrov Savunması, Modern Atak
rnbqkb1r/pppp1ppp/5n2/4p3/4P3/2N2N2/PPPP1PPP/R1BQKB1R b KQkq	Petrov Savunması	Petrov Savunması, Üç At Açılışı
rnbqkb1r/pppp1ppp/5n2/4p3/4P3/2N2P2/PPPP2PP/R1BQKBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, King Head Açılışı
rnbqkb1r/pppp1ppp/5n2/4p3/4P3/2N3P1/PPPP1P1P/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Mieses Varyantı
rnbqkb1r/pppp1ppp/5n2/4p3/4P3/2N5/PPPP1PPP/R1BQKBNR w KQkq	Viyana Açılışı	Viyana Açılışı, Falkbeer Varyantı
rnbqkb1r/pppp1ppp/5n2/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması
rnbqkb1r/pppp1ppp/5n2/4p3/4P3/P1N5/1PPP1PPP/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Mengarini Varyantı
rnbqkb1r/pppp1ppp/5n2/4p3/4PP2/2N5/PPPP2PP/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Viyana Gambiti
rnbqkb1r/pppp1ppp/5n2/4p3/4PP2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Petrov Savunması
rnbqkb1r/pppp1ppp/5n2/4pQ2/4P3/8/PPPP1PPP/RNB1KBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Speers
rnbqkb1r/pppp1ppp/5n2/8/1P2p3/6P1/P1PPPP1P/RNBQKBNR b KQkq	Macar Açılışı	Macar Açılışı, Ters Brooklyn Savunması, Brooklyn Benko Gambiti
rnbqkb1r/pppp1ppp/5n2/8/2B1P3/8/PB3PPP/RN1QK1NR w KQkq	Kabul Edilen Danimarka Gambiti	Kabul Edilen Danimarka Gambiti, Klasik Savunma
rnbqkb1r/pppp1ppp/5n2/8/2B1Pp2/2N5/PPPP2PP/R1BQK1NR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Bogoljubow Varyantı
rnbqkb1r/pppp1ppp/5n2/8/2B1Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Cozio Savunması
rnbqkb1r/pppp1ppp/5n2/8/2BpP3/2P5/PP3PPP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Warsaw Gambiti
rnbqkb1r/pppp1ppp/5n2/8/2BpP3/5N2/PPP2PPP/RNBQK2R b KQkq	Fil Açılışı	Fil Açılışı, Urusov Gambiti
rnbqkb1r/pppp1ppp/5n2/8/2P2p2/4PN2/PP1P2PP/RNBQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Kahiko-Hula Gambiti
rnbqkb1r/pppp1ppp/5n2/8/3pP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması, Modern Atak
rnbqkb1r/pppp1ppp/5n2/8/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Schallopp Savunması
rnbqkb1r/pppp1ppp/5n2/8/5p2/2N1PN2/PPPP2PP/R1BQKB1R b KQkq	Van't Kruijs Açılışı	Van't Kruijs Açılışı, Keoni-Hiva Gambiti, Akahi Varyantı
rnbqkb1r/pppp1ppp/8/1B2P3/3pn3/5N2/PPP2PPP/RNBQK2R b KQkq	Petrov Savunması	Petrov Savunması, Modern Atak, Tal Gambiti
rnbqkb1r/pppp1ppp/8/4N3/4n3/8/PPPP1PPP/RNBQKB1R w KQkq	Petrov Savunması	Petrov Savunması, Damiano Varyantı
rnbqkb1r/pppp1ppp/8/4P2n/5pP1/5N2/PPPP3P/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Schallopp Savunması, Tashkent Atağı
rnbqkb1r/pppp1ppp/8/4P3/2P1P1n1/8/PP3PPP/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti, Ana Devam Yolu, Alekhine Varyantı
rnbqkb1r/pppp1ppp/8/4P3/2P1n3/8/PP2PPPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti, Fajarowicz Savunması
rnbqkb1r/pppp1ppp/8/4P3/2P1n3/8/PPQ1PPPP/RNB1KBNR b KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti, Fajarowicz Savunması, Steiner Varyantı
rnbqkb1r/pppp1ppp/8/4P3/2P1n3/P7/1P2PPPP/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti, Fajarowicz Savunması, Bonsdorf Varyantı
rnbqkb1r/pppp1ppp/8/4P3/2P2Bn1/8/PP2PPPP/RN1QKBNR b KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti, Ana Devam Yolu, Rubinstein Varyantı
rnbqkb1r/pppp1ppp/8/4P3/2P3n1/5N2/PP2PPPP/RNBQKB1R b KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti, Ana Devam Yolu, Adler Varyantı
rnbqkb1r/pppp1ppp/8/4P3/2P3n1/8/PP2PPPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti, Ana Devam Yolu
rnbqkb1r/pppp1ppp/8/4P3/3Qn3/5N2/PPP2PPP/RNB1KB1R b KQkq	Petrov Savunması	Petrov Savunması, Modern Atak, Center Atağı
rnbqkb1r/pppp1ppp/8/4P3/3pn3/5N2/PPP1QPPP/RNB1KB1R b KQkq	Petrov Savunması	Petrov Savunması, Modern Atak, Steinitz Varyantı
rnbqkb1r/pppp1ppp/8/4n3/2P1P3/8/PP3PPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Budapest Gambiti, Ana Devam Yolu, Alekhine Varyantı, Abonyi Varyantı
rnbqkb1r/pppp1ppp/8/4p1P1/3P4/8/PPP1PPP1/RN1QKBNR w KQkq	Trompowsky Atağı	Trompowsky Atağı, Raptor Varyantı, Hergert Gambiti
rnbqkb1r/pppp1ppp/8/4p3/2B1n3/2N2N2/PPPP1PPP/R1BQK2R b KQkq	Fil Açılışı	Fil Açılışı, Boden-Kieseritzky Gambiti
rnbqkb1r/pppp1ppp/8/4p3/2B1n3/2N5/PPPP1PPP/R1BQK1NR w KQkq	Viyana Açılışı	Viyana Açılışı, Frankenstein-Dracula Varyantı
rnbqkb1r/pppp1ppp/8/4p3/2B1n3/2N5/PPPP1PPP/RNBQK2R b KQkq	Fil Açılışı	Fil Açılışı, Pachman Gambiti
rnbqkb1r/pppp1ppp/8/4p3/3Pn3/3B1N2/PPP2PPP/RNBQK2R b KQkq	Petrov Savunması	Petrov Savunması, Modern Atak, Center Varyantı
rnbqkb1r/pppp1ppp/8/6N1/2P1p1n1/2N5/PP1PPPPP/R1BQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English, Erbenheimer Gambiti
rnbqkb1r/pppp1ppp/8/8/2BQn3/5N2/PPP2PPP/RNB1K2R b KQkq	Fil Açılışı	Fil Açılışı, Urusov Gambiti, Keidansky Gambiti
rnbqkb1r/pppp2pp/4pn2/5p2/2PP4/6P1/PP2PPBP/RNBQK1NR b KQkq	Hollanda Savunması	Hollanda Savunması, Klasik Varyant
rnbqkb1r/pppp2pp/4pn2/5p2/3P4/6PN/PPP1PPBP/RNBQK2R b KQkq	Hollanda Savunması	Hollanda Savunması, Blackburne Varyantı
rnbqkb1r/pppp2pp/5n2/4N3/2B1p3/8/PPPP1PPP/RNBQK2R w KQkq	Leton Gambiti	Leton Gambiti, Corkscrew Karşı Gambiti
rnbqkb1r/pppp2pp/5n2/4pp2/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	Leton Gambiti	Leton Gambiti, Mayet Atağı, Morgado Savunması
rnbqkb1r/ppppnppp/8/4P3/8/8/PPPPP1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, Platz Gambiti
rnbqkb1r/ppppnppp/8/8/2B1Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Steinitz Savunması
rnbqkb1r/ppppnppp/8/8/3pP3/2P5/PP3PPP/RNBQKBNR w KQkq	Kabul Edilen Danimarka Gambiti	Kabul Edilen Danimarka Gambiti, Svenonius Savunması
rnbqkb1r/ppppnppp/8/8/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bonsch-Osmolovsky Varyantı
rnbqkb1r/ppppp1pp/5n2/5p2/2P1P3/2N5/PP1P1PPP/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Dutch Varyantı, Ferenc Gambiti
rnbqkb1r/ppppp1pp/5n2/5p2/2PP4/2N5/PP2PPPP/R1BQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Queen Knight Varyantı
rnbqkb1r/ppppp1pp/5n2/5p2/2PP4/6P1/PP2PP1P/RNBQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Fianchetto Varyantı
rnbqkb1r/ppppp1pp/5n2/5p2/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Hollanda Savunması	Hollanda Savunması, Normal Varyant
rnbqkb1r/ppppp1pp/5n2/5p2/3P2P1/2N5/PPP1PP1P/R1BQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Spielmann Gambiti
rnbqkb1r/ppppp1pp/5n2/5p2/3P2P1/7P/PPP1PP2/RNBQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Janzen-Korchnoi Gambiti
rnbqkb1r/ppppp1pp/5n2/5p2/3P4/2P2N2/PP2PPPP/RNBQKB1R b KQkq	Hollanda Savunması	Hollanda Savunması, Barcza Varyantı
rnbqkb1r/ppppp1pp/5n2/5p2/4P3/3P1N2/PPP2PPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Lisitsyn Gambiti Deferred
rnbqkb1r/ppppp1pp/5n2/6B1/3Pp3/2N5/PPP2PPP/R2QKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Staunton Gambiti
rnbqkb1r/ppppp1pp/5n2/8/2P1p1P1/2N5/PP1P1P1P/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Porcupine Varyantı
rnbqkb1r/ppppp1pp/5n2/8/3Pp1P1/2N5/PPP2P1P/R1BQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Staunton Gambiti, Tartakower Varyantı
rnbqkb1r/ppppp1pp/5n2/8/3Pp3/2N2P2/PPP3PP/R1BQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Blackmar Second Gambiti
rnbqkb1r/ppppp1pp/5n2/8/4pPP1/2N5/PPPP3P/R1BQKBNR b KQkq	Bird Açılışı	Bird Açılışı, Swiss Gambiti
rnbqkb1r/ppppp1pp/5p2/4P3/3Pn3/8/PPP2PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Mokele Mbembe, Modern Devam Yolu
rnbqkb1r/ppppp2p/5np1/5p2/2PP4/6P1/PP2PP1P/RNBQKBNR w KQkq	Hollanda Savunması	Hollanda Savunması, Leningrad Varyantı
rnbqkb1r/ppppp2p/5np1/5p2/3P4/6P1/PPP1PPBP/RNBQK1NR w KQkq	Hollanda Savunması	Hollanda Savunması, Semi-Leningrad Varyantı
rnbqkb1r/ppppp2p/5np1/6B1/3Pp2P/2N5/PPP2PP1/R2QKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Staunton Gambiti, Alekhine Varyantı
rnbqkb1r/ppppp2p/5np1/6B1/3Pp3/2N2P2/PPP3PP/R2QKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Staunton Gambiti, Lasker Varyantı
rnbqkb1r/ppppp2p/5ppn/8/2PPP3/8/PP3PPP/RNBQKBNR w KQkq	Su Aygırı Savunması	Su Aygırı Savunması
rnbqkb1r/ppppp2p/6pn/5p2/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Hollanda Savunması	Hollanda Savunması, Bladel Varyantı
rnbqkb1r/pppppBpp/8/8/4n3/8/PPPP1PPP/RNBQK1NR b KQkq	Alekhine Savunması	Alekhine Savunması, Krejcik Varyantı, Krejcik Gambiti
rnbqkb1r/pppppnpp/5p2/8/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Arctic Savunması, Drunken Knight Varyantı
rnbqkb1r/pppppp1p/5n2/6p1/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Medusa Gambiti
rnbqkb1r/pppppp1p/5np1/3P4/2P5/8/PP2PPPP/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Anti-Grünfeld, İlerleme Varyantı
rnbqkb1r/pppppp1p/5np1/6B1/3P4/5N2/PPP1PPPP/RN1QKB1R b KQkq	Torre Atağı	Torre Atağı, Fianchetto Savunması
rnbqkb1r/pppppp1p/5np1/7P/3P4/8/PPP1PPP1/RNBQKBNR b KQkq	Modern Savunma	Modern Savunma, Lizard Savunması, Pirc-Diemer Gambiti
rnbqkb1r/pppppp1p/5np1/8/1P2P3/8/PBPP1PPP/RN1QKBNR b KQkq	Polonya Açılışı	Polonya Açılışı, King Indian Varyantı, Schiffler Atağı
rnbqkb1r/pppppp1p/5np1/8/1P3P2/5N2/P1PPP1PP/RNBQKB1R b KQkq	Bird Açılışı	Bird Açılışı, Batavo-Polish Atağı
rnbqkb1r/pppppp1p/5np1/8/1P6/5N2/PBPPPPPP/RN1QKB1R b KQkq	Polonya Açılışı	Polonya Açılışı, Zukertort Sistemi
rnbqkb1r/pppppp1p/5np1/8/1P6/5NP1/P1PPPP1P/RNBQKB1R b KQkq	Şah Hint Atağı	Şah Hint Atağı, Smyslov Varyantı
rnbqkb1r/pppppp1p/5np1/8/1P6/8/PBPPPPPP/RN1QKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, King Indian Varyantı
rnbqkb1r/pppppp1p/5np1/8/1PP5/5N2/P2PPPPP/RNBQKB1R b KQkq	İngiliz Orangutan	İngiliz Orangutan
rnbqkb1r/pppppp1p/5np1/8/2P5/5N2/PP1PPPPP/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, King Indian Dizilişi
rnbqkb1r/pppppp1p/5np1/8/2PP3P/8/PP2PPP1/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Anti-Grünfeld, Basman-Williams Atağı
rnbqkb1r/pppppp1p/5np1/8/2PP4/2N5/PP2PPPP/R1BQKBNR b KQkq	Şah Hint Savunması	Şah Hint Savunması
rnbqkb1r/pppppp1p/5np1/8/2PP4/5N2/PP2PPPP/RNBQKB1R b KQkq	Şah Hint Savunması	Şah Hint Savunması, Normal Varyant, King Knight Varyantı
rnbqkb1r/pppppp1p/5np1/8/2PP4/5P2/PP2P1PP/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Anti-Grünfeld, Alekhine Varyantı
rnbqkb1r/pppppp1p/5np1/8/2PP4/6P1/PP2PP1P/RNBQKBNR b KQkq	Şah Hint Savunması	Şah Hint Savunması, Fianchetto Varyantı, Immediate Fianchetto
rnbqkb1r/pppppp1p/5np1/8/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, West Hint Savunması
rnbqkb1r/pppppp1p/5np1/8/2PP4/8/PPQ1PPPP/RNB1KBNR b KQkq	Vezir Piyonu, Mengarini Atağı	Vezir Piyonu, Mengarini Atağı
rnbqkb1r/pppppp1p/5np1/8/3P1B2/5N2/PPP1PPPP/RN1QKB1R b KQkq	Londra Sistemi	Londra Sistemi
rnbqkb1r/pppppp1p/5np1/8/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Doğu Hint Savunması	Doğu Hint Savunması
rnbqkb1r/pppppp1p/5np1/8/3P4/5NP1/PPP1PP1P/RNBQKB1R b KQkq	Hint Savunması	Hint Savunması, Przepiorka Varyantı
rnbqkb1r/pppppp1p/5np1/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Modern Savunma	Modern Savunma, Norwegian Savunması
rnbqkb1r/pppppp1p/5np1/8/6P1/1P6/PBPPPP1P/RN1QKBNR b KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Spike Varyantı
rnbqkb1r/pppppp1p/5np1/8/8/5NP1/PPPPPP1P/RNBQKB1R w KQkq	Şah Hint Atağı	Şah Hint Atağı, Simetrik Savunma
rnbqkb1r/pppppp1p/5np1/8/PP6/5N2/2PPPPPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Myers Polonya Atağı
rnbqkb1r/pppppp1p/6pn/8/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Zukertort Savunması	Zukertort Savunması, Kingside Varyantı
rnbqkb1r/pppppp1p/8/6p1/3PnB2/8/PPP1PPPP/RN1QKBNR w KQkq	Trompowsky Atağı	Trompowsky Atağı, Borg Varyantı
rnbqkb1r/ppppppp1/5n2/7p/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Goldsmith Savunması	Goldsmith Savunması, Picklepuss Savunması
rnbqkb1r/pppppppp/1n6/2P1P3/8/8/PP1P1PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, İki Piyon Atağı, Lasker Varyantı
rnbqkb1r/pppppppp/1n6/4P3/2P5/1P6/P2P1PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Steiner Varyantı
rnbqkb1r/pppppppp/1n6/4P3/P1P5/8/1P1P1PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, İki Piyon Atağı, Tate Varyantı
rnbqkb1r/pppppppp/5n2/3P4/8/8/PPP1PPPP/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Pawn Push Varyantı
rnbqkb1r/pppppppp/5n2/6B1/3P4/3B4/PPP2PPP/RN1QK1NR b KQkq	Hint Savunması	Hint Savunması, Omega Gambiti, Arafat Gambiti
rnbqkb1r/pppppppp/5n2/6B1/3P4/8/PPP1PPPP/RN1QKBNR b KQkq	Trompowsky Atağı	Trompowsky Atağı
rnbqkb1r/pppppppp/5n2/8/1PP5/8/P2PPPPP/RNBQKBNR b KQkq	İngiliz Orangutan	İngiliz Orangutan
rnbqkb1r/pppppppp/5n2/8/2B1P3/8/PPPP1PPP/RNBQK1NR b KQkq	Alekhine Savunması	Alekhine Savunması, Krejcik Varyantı
rnbqkb1r/pppppppp/5n2/8/2P1P3/8/PP1P1PPP/RNBQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Achilles-Omega Gambiti
rnbqkb1r/pppppppp/5n2/8/2P2P2/8/PP1PP1PP/RNBQKBNR b KQkq	Bird Açılışı	Bird Açılışı, Mujannah
rnbqkb1r/pppppppp/5n2/8/2P5/2N5/PP1PPPPP/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Queen Knight Varyantı
rnbqkb1r/pppppppp/5n2/8/2P5/5N2/PP1PPPPP/RNBQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, King Knight Varyantı
rnbqkb1r/pppppppp/5n2/8/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması
rnbqkb1r/pppppppp/5n2/8/2PP4/8/PP2PPPP/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Normal Varyant
rnbqkb1r/pppppppp/5n2/8/3P1B2/8/PPP1PPPP/RN1QKBNR b KQkq	Hint Savunması	Hint Savunması, Hızlandırılmış Londra Sistemi
rnbqkb1r/pppppppp/5n2/8/3P1P2/8/PPP1P1PP/RNBQKBNR b KQkq	Canard Açılışı	Canard Açılışı
rnbqkb1r/pppppppp/5n2/8/3P2P1/8/PPP1PP1P/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Gibbins-Weidenhagen Gambiti
rnbqkb1r/pppppppp/5n2/8/3P4/1P6/P1P1PPPP/RNBQKBNR b KQkq	Basque Açılışı	Basque Açılışı
rnbqkb1r/pppppppp/5n2/8/3P4/5N2/PPP1PPPP/RNBQKB1R b KQkq	Hint Savunması	Hint Savunması, Knights Varyantı
rnbqkb1r/pppppppp/5n2/8/3P4/5P2/PPP1P1PP/RNBQKBNR b KQkq	Paleface Atağı	Paleface Atağı
rnbqkb1r/pppppppp/5n2/8/3P4/6P1/PPP1PP1P/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Tartakower Atağı
rnbqkb1r/pppppppp/5n2/8/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması
rnbqkb1r/pppppppp/5n2/8/3PP3/5P2/PPP4P/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Gibbins-Weidenhagen Gambiti, Maltese Falcon
rnbqkb1r/pppppppp/5n2/8/3PP3/8/PPP2PPP/RNBQKBNR b KQkq	Hint Savunması	Hint Savunması, Omega Gambiti
rnbqkb1r/pppppppp/5n2/8/4P3/3P4/PPP2PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Maróczy Varyantı
rnbqkb1r/pppppppp/5n2/8/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Lemberger Gambiti
rnbqkb1r/pppppppp/5n2/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması
rnbqkb1r/pppppppp/5n2/8/6P1/2N5/PPPPPP1P/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Tübingen Gambiti
rnbqkb1r/pppppppp/5n2/8/8/1P3N2/P1PPPPPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Nimzo-Larsen Varyantı
rnbqkb1r/pppppppp/5n2/8/8/1P6/P1PPPPPP/RNBQKBNR w KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Indian Varyantı
rnbqkb1r/pppppppp/5n2/8/8/4PN2/PPPP1PPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Quiet Sistemi
rnbqkb1r/pppppppp/5n2/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı
rnbqkb1r/pppppppp/5n2/8/8/6P1/PPPPPP1P/RNBQKBNR w KQkq	Macar Açılışı	Macar Açılışı, Hint Savunması
rnbqkb1r/pppppppp/7n/8/1P6/8/P1PPPPPP/RNBQKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Karniewski Varyantı
rnbqkb1r/pppppppp/7n/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Su Aygırı Savunması	Su Aygırı Savunması
rnbqkb1r/pppppppp/7n/8/5P2/8/PPPPP1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, Horsefly Savunması
rnbqkb1r/pppppppp/8/3nP3/2P5/8/PP1P1PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, İki Piyon Atağı
rnbqkb1r/pppppppp/8/3nP3/3P4/8/PPP2PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması
rnbqkb1r/pppppppp/8/3nP3/8/1P6/P1PP1PPP/RNBQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Welling Varyantı
rnbqkb1r/pppppppp/8/3nP3/8/2N5/PPPP1PPP/R1BQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Sämisch Atağı
rnbqkb1r/pppppppp/8/3nP3/8/8/PPPP1PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Normal Varyant
rnbqkb1r/pppppppp/8/3nP3/8/N7/PPPP1PPP/R1BQKBNR b KQkq	Alekhine Savunması	Alekhine Savunması, Buckley Atağı
rnbqkb1r/pppppppp/8/4P3/2P2n2/8/PP1P1PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, The Squirrel
rnbqkb1r/pppppppp/8/4P3/4n3/8/PPPP1PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Mokele Mbembe
rnbqkb1r/pppppppp/8/6B1/3Pn2P/8/PPP1PPP1/RN1QKBNR b KQkq	Trompowsky Atağı	Trompowsky Atağı, Raptor Varyantı
rnbqkb1r/pppppppp/8/8/3P2n1/8/PPP1PP1P/RNBQKBNR w KQkq	Hint Savunması	Hint Savunması, Kabul Edilen Gibbins-Weidenhagen Gambiti
rnbqkb1r/pppppppp/8/8/3Pn2B/8/PPP1PPPP/RN1QKBNR b KQkq	Trompowsky Atağı	Trompowsky Atağı, Edge Varyantı
rnbqkb1r/pppppppp/8/8/3Pn3/5N2/PPP1PPPP/RNBQKB1R w KQkq	Döry Savunması	Döry Savunması
rnbqkbnr/1p1p1p1p/p3p1p1/8/2PNP3/8/PP3PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Maróczy Bind, Hedgehog Varyantı
rnbqkbnr/1p1p1p1p/p3p1p1/8/3NP3/3B4/PPP2PPP/RNBQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Swiss Cheese Varyantı
rnbqkbnr/1p1p1ppp/p3p3/2p5/2P1P3/5N2/PP1P1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Maróczy Bind, Paulsen Devam Yolu
rnbqkbnr/1p1p1ppp/p3p3/2p5/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Drazic Varyantı
rnbqkbnr/1p1p1ppp/p3p3/2p5/4P3/2N3P1/PPPPNP1P/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
rnbqkbnr/1p1p1ppp/p3p3/8/2PNP3/8/PP3PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Maróczy Bind, Réti Varyantı
rnbqkbnr/1p1p1ppp/p3p3/8/3NP3/2N5/PPP2PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Knight Varyantı
rnbqkbnr/1p1p1ppp/p3p3/8/3NP3/3B4/PPP2PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Modern Varyant
rnbqkbnr/1p1p1ppp/p3p3/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı
rnbqkbnr/1p1p1ppp/p3p3/8/4P3/2N2N2/PP3PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Kan Dizilişi
rnbqkbnr/1p1p1ppp/p7/4p3/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Normal Sistemi, Taimanov Devam Yolu
rnbqkbnr/1p1ppppp/2p5/pP6/8/8/PBPPPPPP/RN1QKBNR b KQkq	Polonya Açılışı	Polonya Açılışı, Outflank Varyantı, Schuehler Gambiti
rnbqkbnr/1p1ppppp/8/pp6/4P3/8/PBPP1PPP/RN1QKBNR b KQkq	Polonya Açılışı	Polonya Açılışı, Schuehler Gambiti
rnbqkbnr/1p1ppppp/p7/2p5/1P2P3/5N2/P1PP1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Wing Gambiti
rnbqkbnr/1p1ppppp/p7/2p5/2P1P3/5N2/PP1P1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Maróczy Bind
rnbqkbnr/1p1ppppp/p7/2p5/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Normal Sistemi
rnbqkbnr/1p1ppppp/p7/2p5/4P3/1P3N2/P1PP1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Kieseritzky Sistemi
rnbqkbnr/1p1ppppp/p7/2p5/4P3/2N2N2/PPPP1PPP/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Yerevan Sistemi
rnbqkbnr/1p1ppppp/p7/2p5/4P3/2P2N2/PP1P1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Venice Sistemi
rnbqkbnr/1p1ppppp/p7/2p5/4P3/3P1N2/PPP2PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Quiet Sistemi
rnbqkbnr/1p1ppppp/p7/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı
rnbqkbnr/1p1ppppp/p7/2p5/4P3/5N2/PPPPBPPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Aronin Sistemi
rnbqkbnr/1p1ppppp/p7/2p5/4P3/5NP1/PPPP1P1P/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Réti Sistemi
rnbqkbnr/1p1ppppp/p7/8/2BpP3/5N2/PPP2PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Normal Sistemi, Cortlever Gambiti
rnbqkbnr/1p1ppppp/p7/8/3QP3/5N2/PPP2PPP/RNB1KB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Normal Sistemi, Zagorovsky Devam Yolu
rnbqkbnr/1p1ppppp/p7/8/3pP3/2P2N2/PP3PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Normal Sistemi, Smith-Morra Devam Yolu
rnbqkbnr/1p2pppp/p2p4/2p5/2P1P3/5N2/PP1P1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Maróczy Bind, Robatsch Devam Yolu
rnbqkbnr/1p2pppp/p2p4/2p5/4P3/2P2N2/PP1P1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Venice Sistemi, Steiner Devam Yolu
rnbqkbnr/1pp1pppp/p7/8/2pP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Alekhine Savunması
rnbqkbnr/1pp1pppp/p7/8/2pPP3/5N2/PP3PPP/RNBQKB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Alekhine Savunması, Borisenko-Furman Varyantı
rnbqkbnr/1pp2ppp/p3p3/3p4/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Janowski Varyantı
rnbqkbnr/1pp2ppp/p3p3/3p4/3PP3/8/PPPN1PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Modern Sistemi
rnbqkbnr/1ppp1ppp/p3p3/8/2PPP3/8/PP3PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, St. George Savunması, Three Pawn Atağı
rnbqkbnr/1ppp1ppp/p3p3/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, St. George Savunması
rnbqkbnr/1ppp1ppp/p7/4p3/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	St. George Savunması	St. George Savunması, Zilbermints Gambiti
rnbqkbnr/1ppppppp/8/p7/1P6/P7/2PPPPPP/RNBQKBNR b KQkq	Anderssen Açılışı	Anderssen Açılışı, Polonya Gambiti
rnbqkbnr/1ppppppp/8/p7/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Ware Savunması	Ware Savunması
rnbqkbnr/1ppppppp/8/p7/7P/8/PPPPPPP1/RNBQKBNR w KQkq	Kádas Açılışı	Kádas Açılışı, Koola-Koola Varyantı
rnbqkbnr/1ppppppp/8/p7/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Ware Savunması
rnbqkbnr/1ppppppp/8/p7/P7/8/1PPPPPPP/RNBQKBNR w KQkq	Ware Açılışı	Ware Açılışı, Symmetric Varyantı
rnbqkbnr/1ppppppp/p7/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	St. George Savunması	St. George Savunması
rnbqkbnr/1ppppppp/p7/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, St. George Savunması
rnbqkbnr/2p1pppp/p7/1p6/2pP4/4PN2/PP3PPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Alekhine Savunması, Haberditz Varyantı
rnbqkbnr/2pp1ppp/4p3/1p6/3PP3/8/PP3PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, St. George Savunması, St. George Gambiti
rnbqkbnr/2pp1ppp/p3p3/1p6/2PPP3/8/PP3PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, St. George Savunması, Sanky-George Gambiti
rnbqkbnr/3p1ppp/p3p3/1p6/3NP3/2N3P1/PPP2P1P/R1BQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Wing Atağı, Fianchetto Varyantı
rnbqkbnr/3p1ppp/p3p3/1p6/3NP3/2N5/PPP2PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kan Varyantı, Wing Atağı
rnbqkbnr/3p1ppp/p3p3/1pp5/2P5/2N2NP1/PP1PPP1P/R1BQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Shabalov Gambiti
rnbqkbnr/3ppppp/p7/1pp5/4P3/2P2N2/PP1P1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, O'Kelly Varyantı, Venice Sistemi, Ljubojevic Devam Yolu
rnbqkbnr/p1p1pppp/8/1p1p4/2P5/5N2/PP1PPPPP/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Zilbermints Gambiti
rnbqkbnr/p1p1pppp/8/1p1p4/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Zilbermints Gambiti
rnbqkbnr/p1p1pppp/8/1p6/2pP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Slav Gambiti
rnbqkbnr/p1p1pppp/8/1p6/2pPP3/8/PP3PPP/RNBQKBNR w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Central Varyantı, Greco Varyantı
rnbqkbnr/p1p2ppp/1p2p3/3p4/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Alapin Varyantı
rnbqkbnr/p1pp1ppp/1p2p3/8/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	İngiliz Savunması	İngiliz Savunması
rnbqkbnr/p1pp1ppp/4p3/1p6/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Baeuerle Gambiti
rnbqkbnr/p1pp1ppp/8/1p2p3/8/1B2P3/PPPP1PPP/RNBQK1NR b KQkq	Van't Kruijs Açılışı	Van't Kruijs Açılışı, Bouncing Bishop Varyantı
rnbqkbnr/p1pp1ppp/8/1p6/2B1Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Kieseritzky Gambiti
rnbqkbnr/p1pp2pp/8/1B2pp2/4P3/8/PPPP1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Thorold Gambiti
rnbqkbnr/p1pp2pp/8/1p2pp2/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	Leton Gambiti	Leton Gambiti, Mayet Atağı, Strautins Gambiti
rnbqkbnr/p1pppppp/1p6/8/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	İngiliz Savunması	İngiliz Savunması
rnbqkbnr/p1pppppp/1p6/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Owen Savunması	Owen Savunması
rnbqkbnr/p1pppppp/1p6/8/8/1P6/P1PPPPPP/RNBQKBNR w KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Simetrik Varyant
rnbqkbnr/p1pppppp/1p6/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Queenside Fianchetto Varyantı
rnbqkbnr/p1pppppp/8/1p6/1P6/8/P1PPPPPP/RNBQKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Simetrik Varyant
rnbqkbnr/p1pppppp/8/1p6/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Jaenisch Gambiti
rnbqkbnr/p1pppppp/8/1p6/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Polonya Savunması	Polonya Savunması
rnbqkbnr/p1pppppp/8/1p6/5P2/8/PPPPP1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, Myers Savunması
rnbqkbnr/p1pppppp/8/1p6/8/1P6/P1PPPPPP/RNBQKBNR w KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Polonya Varyantı
rnbqkbnr/p1pppppp/8/1p6/8/2N5/PPPPPPPP/R1BQKBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Laroche Gambiti
rnbqkbnr/p1pppppp/8/1p6/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Polonya Savunması
rnbqkbnr/p2p1ppp/2p5/1B2p3/4P3/8/PPPP1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Anderssen Gambiti
rnbqkbnr/p2ppppp/1p6/2P5/8/8/PPP1PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Cormorant Gambiti
rnbqkbnr/p2ppppp/1p6/2p5/4P3/1P6/P1PP1PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Czerniak Atağı, Queen Fianchetto Varyantı
rnbqkbnr/p2ppppp/1p6/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Katalimov Varyantı
rnbqkbnr/p2ppppp/8/1pp5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Polonya Gambiti
rnbqkbnr/p3pppp/2p5/1p1p4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Gurgenidze Counterattack
rnbqkbnr/p3pppp/3p4/1pp5/4P3/5NP1/PPPP1P1P/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kotov Gambiti
rnbqkbnr/p3pppp/8/1ppP4/2p1P3/8/PP3PPP/RNBQKBNR w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Central Varyantı, Rubinstein Savunması, Yefimov Gambiti
rnbqkbnr/p4ppp/8/1pP5/N2p4/8/PP2PPPP/R1BQKBNR w KQkq	Tarrasch Savunması	Tarrasch Savunması, Tarrasch Gambiti
rnbqkbnr/pp1p1ppp/2p5/4p3/1P2P3/8/PBPP1PPP/RN1QKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Labahn Atağı, Polonya Varyantı
rnbqkbnr/pp1p1ppp/2p5/4p3/2B1P3/8/PPPP1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Philidor Counterattack
rnbqkbnr/pp1p1ppp/2p5/4p3/2P1P3/8/PP1P1PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Hızlandırılmış Panov Atağı, Açık Varyantı
rnbqkbnr/pp1p1ppp/2p5/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Gunderam Gambiti
rnbqkbnr/pp1p1ppp/2p5/8/2B1Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Lopez Savunması
rnbqkbnr/pp1p1ppp/4p3/2p1P3/2P5/2N5/PP1P1PPP/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Indian Savunması, Flohr-Mikenas-Carls Varyantı, Nei Gambiti
rnbqkbnr/pp1p1ppp/4p3/2p5/1P2P3/5N2/P1PP1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti Deferred
rnbqkbnr/pp1p1ppp/4p3/2p5/2P1P3/5N2/PP1P1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Kramnik Varyantı
rnbqkbnr/pp1p1ppp/4p3/2p5/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Franco-Sicilian Savunması
rnbqkbnr/pp1p1ppp/4p3/2p5/4P3/1P3N2/P1PP1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, French Varyantı, Westerinen Atağı
rnbqkbnr/pp1p1ppp/4p3/2p5/4P3/2N3P1/PPPP1P1P/R1BQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
rnbqkbnr/pp1p1ppp/4p3/2p5/4P3/2N5/PPPP1PPP/R1BQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
rnbqkbnr/pp1p1ppp/4p3/2p5/4P3/2P2N2/PP1P1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Gecikmiş Alapin Varyantı, e6 ile
rnbqkbnr/pp1p1ppp/4p3/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, French Varyantı
rnbqkbnr/pp1p1ppp/4p3/2pP4/4P3/8/PPP2PPP/RNBQKBNR b KQkq	Benoni Savunması	Benoni Savunması, French Benoni
rnbqkbnr/pp1p1ppp/4p3/8/3pP3/2P2N2/PP3PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Smith-Morra Gambiti Deferred
rnbqkbnr/pp1p1ppp/4p3/8/3pP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, French Varyantı, Açık
rnbqkbnr/pp1p1ppp/8/2p1p3/1P6/8/PBPPPPPP/RN1QKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Wolferts Gambiti
rnbqkbnr/pp1p1ppp/8/2p1p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Jalalabad Varyantı
rnbqkbnr/pp1p1ppp/8/2p1p3/4PP2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Mafia Savunması
rnbqkbnr/pp1p1ppp/8/2p5/2BpP3/5N2/PPP2PPP/RNBQK2R b KQkq	Merkez Açılışı	Merkez Açılışı, Kieseritzky Varyantı
rnbqkbnr/pp1p1ppp/8/2p5/3p1P2/2P2N2/PP2P1PP/RNBQKB1R b KQkq	Bird Açılışı	Bird Açılışı, Siegener Gambiti
rnbqkbnr/pp1p1ppp/8/2p5/3pP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Merkez Açılışı	Merkez Açılışı, Kieseritzky Varyantı
rnbqkbnr/pp1p1ppp/8/2pPp3/8/8/PPP1PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Old Benoni
rnbqkbnr/pp1p1ppp/8/4p3/1P1p4/5N2/P1P1PPPP/RNBQKB1R w KQkq	Benoni Savunması	Benoni Savunması, Zilbermints-Benoni Gambiti, Tamarkin Karşı Gambiti
rnbqkbnr/pp1p1ppp/8/4p3/3pP3/2P2N2/PP3PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Morphy Gambiti, Andreaschek Gambiti
rnbqkbnr/pp1p1ppp/8/4p3/3pP3/2P5/PP3PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Reddedilen Smith-Morra Gambiti, Center Dizilişi
rnbqkbnr/pp1pp1pp/2p5/5p2/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Massachusetts Savunması
rnbqkbnr/pp1pp1pp/8/2p2p2/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Brussels Gambiti
rnbqkbnr/pp1pp1pp/8/2pP1p2/4P3/8/PPP2PPP/RNBQKBNR b KQkq	Benoni Savunması	Benoni Savunması, Benoni-Staunton Gambiti
rnbqkbnr/pp1pp1pp/8/2pP1p2/8/8/PPP1PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Old Benoni, Mujannah Dizilişi
rnbqkbnr/pp1pp2p/6p1/2p2p2/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Frederico Varyantı
rnbqkbnr/pp1ppp1p/6p1/2p5/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Hyperaccelerated Ejderha
rnbqkbnr/pp1ppp1p/6p1/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Hyperaccelerated Ejderha
rnbqkbnr/pp1ppp1p/6p1/8/4P3/2N5/PP3PPP/R1BQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Fianchetto Savunması
rnbqkbnr/pp1pppp1/7p/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Bücker Varyantı
rnbqkbnr/pp1ppppp/2p5/8/1P2P3/8/P1PP1PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Labahn Atağı
rnbqkbnr/pp1ppppp/2p5/8/1P6/8/P1PPPPPP/RNBQKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Outflank Varyantı
rnbqkbnr/pp1ppppp/2p5/8/2B1P3/8/PPPP1PPP/RNBQK1NR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Hillbilly Atağı
rnbqkbnr/pp1ppppp/2p5/8/2P1P3/8/PP1P1PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Hızlandırılmış Panov Atağı
rnbqkbnr/pp1ppppp/2p5/8/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Caro-Kann Defensive Sistemi
rnbqkbnr/pp1ppppp/2p5/8/3PP3/8/PPP2PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması
rnbqkbnr/pp1ppppp/2p5/8/4P1P1/8/PPPP1P1P/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Spike Varyantı
rnbqkbnr/pp1ppppp/2p5/8/4P3/1P6/P1PP1PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Euwe Atağı
rnbqkbnr/pp1ppppp/2p5/8/4P3/2N5/PPPP1PPP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması
rnbqkbnr/pp1ppppp/2p5/8/4P3/3P4/PPP2PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Breyer Varyantı
rnbqkbnr/pp1ppppp/2p5/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması
rnbqkbnr/pp1ppppp/2p5/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Slav Invitation
rnbqkbnr/pp1ppppp/8/1Bp5/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	Sicilya Savunması	Sicilya Savunması, Nyezhmetdinov-Rossolimo Atağı, Brooklyn Retreat Savunması
rnbqkbnr/pp1ppppp/8/2P5/8/8/PPP1PPPP/RNBQKBNR b KQkq	Benoni Savunması	Benoni Savunması, Kabul Edilen Benoni Gambiti
rnbqkbnr/pp1ppppp/8/2p5/1P1P4/8/P1P1PPPP/RNBQKBNR b KQkq	Benoni Savunması	Benoni Savunması, Zilbermints-Benoni Gambiti
rnbqkbnr/pp1ppppp/8/2p5/1P2P3/8/P1PP1PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti
rnbqkbnr/pp1ppppp/8/2p5/1P5P/8/P1PPPPP1/RNBQKBNR b KQkq	Kádas Açılışı	Kádas Açılışı, Kádas Gambiti
rnbqkbnr/pp1ppppp/8/2p5/1P6/2N5/P1PPPPPP/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Düsseldorf Gambiti
rnbqkbnr/pp1ppppp/8/2p5/1P6/8/P1PPPPPP/RNBQKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Birmingham Gambiti
rnbqkbnr/pp1ppppp/8/2p5/1PP5/8/P2PPPPP/RNBQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Wing Gambiti
rnbqkbnr/pp1ppppp/8/2p5/2B1P3/8/PPPP1PPP/RNBQK1NR b KQkq	Sicilya Savunması	Sicilya Savunması, Bowdler Atağı
rnbqkbnr/pp1ppppp/8/2p5/2P1P3/8/PP1P1PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Staunton-Cochrane Varyantı
rnbqkbnr/pp1ppppp/8/2p5/2P5/2N5/PP1PPPPP/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant, Normal Varyant
rnbqkbnr/pp1ppppp/8/2p5/2P5/5N2/PP1PPPPP/RNBQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant
rnbqkbnr/pp1ppppp/8/2p5/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Simetrik Varyant
rnbqkbnr/pp1ppppp/8/2p5/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Old Benoni
rnbqkbnr/pp1ppppp/8/2p5/3PP3/8/PPP2PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Smith-Morra Gambiti
rnbqkbnr/pp1ppppp/8/2p5/4P1P1/8/PPPP1P1P/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Grob Varyantı
rnbqkbnr/pp1ppppp/8/2p5/4P1Q1/8/PPPP1PPP/RNB1KBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Amazon Atağı
rnbqkbnr/pp1ppppp/8/2p5/4P2P/8/PPPP1PP1/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Myers Atağı, h4 ile
rnbqkbnr/pp1ppppp/8/2p5/4P3/1P6/P1PP1PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Czerniak Atağı
rnbqkbnr/pp1ppppp/8/2p5/4P3/2N5/PPPP1PPP/R1BQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı
rnbqkbnr/pp1ppppp/8/2p5/4P3/2P5/PP1P1PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Alapin Varyantı
rnbqkbnr/pp1ppppp/8/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması
rnbqkbnr/pp1ppppp/8/2p5/4P3/6P1/PPPP1P1P/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Lasker-Dunne Atağı
rnbqkbnr/pp1ppppp/8/2p5/4P3/7N/PPPP1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Brick Varyantı
rnbqkbnr/pp1ppppp/8/2p5/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması
rnbqkbnr/pp1ppppp/8/2p5/4P3/8/PPPPKPPP/RNBQ1BNR b kq	Sicilya Savunması	Sicilya Savunması, King David Açılışı
rnbqkbnr/pp1ppppp/8/2p5/4P3/8/PPPPNPPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Keres Varyantı
rnbqkbnr/pp1ppppp/8/2p5/4P3/N7/PPPP1PPP/R1BQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Kronberger Varyantı
rnbqkbnr/pp1ppppp/8/2p5/4P3/P7/1PPP1PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Mengarini Varyantı
rnbqkbnr/pp1ppppp/8/2p5/4PP2/8/PPPP2PP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, McDonnell Atağı
rnbqkbnr/pp1ppppp/8/2p5/8/1P6/P1PPPPPP/RNBQKBNR w KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, English Varyantı
rnbqkbnr/pp1ppppp/8/2p5/8/2N5/PPPPPPPP/1RBQKBNR b Kkq	Van Geet Açılışı	Van Geet Açılışı, Twyble Atağı
rnbqkbnr/pp1ppppp/8/2p5/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Sicilian Invitation
rnbqkbnr/pp1ppppp/8/2p5/8/6P1/PPPPPP1P/RNBQKBNR w KQkq	Macar Açılışı	Macar Açılışı, Sicilian Invitation
rnbqkbnr/pp1ppppp/8/2p5/P3P3/8/1PPP1PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Myers Atağı, a4 ile
rnbqkbnr/pp1ppppp/8/2pP4/8/8/PPP1PPPP/RNBQKBNR b KQkq	Benoni Savunması	Benoni Savunması, Old Benoni
rnbqkbnr/pp1ppppp/8/8/1P1p4/5N2/P1P1PPPP/RNBQKB1R b KQkq	Benoni Savunması	Benoni Savunması, Zilbermints-Benoni Gambiti
rnbqkbnr/pp1ppppp/8/8/1p2P3/8/PBPP1PPP/RN1QKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti, Abrahams Varyantı
rnbqkbnr/pp1ppppp/8/8/1p2P3/P7/2PP1PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti, Marshall Varyantı
rnbqkbnr/pp1ppppp/8/8/1pP1P3/8/P2P1PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti, Santasiere Varyantı
rnbqkbnr/pp1ppppp/8/8/2P1P3/3p4/PP3PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Reddedilen Smith-Morra Gambiti, Dubois Varyantı
rnbqkbnr/pp1ppppp/8/8/2Pp4/4P3/PP3PPP/RNBQKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Liedmann Gambiti
rnbqkbnr/pp1ppppp/8/8/3p4/4PN2/PPP2PPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Speelsmet Gambiti
rnbqkbnr/pp1ppppp/8/8/3pP3/2P5/PP3PPP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Smith-Morra Gambiti
rnbqkbnr/pp1ppppp/8/8/3pP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Morphy Gambiti
rnbqkbnr/pp1ppppp/8/8/3pPP2/8/PPP3PP/RNBQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Halasz Gambiti
rnbqkbnr/pp1ppppp/8/8/4P3/2Pp4/PP3PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Reddedilen Smith-Morra Gambiti, Push Varyantı
rnbqkbnr/pp1ppppp/8/8/4P3/2p2N2/PP3PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Danish Varyantı
rnbqkbnr/pp1ppppp/8/8/4P3/2p5/PP3PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti
rnbqkbnr/pp1ppppp/8/8/4P3/p7/2PP1PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti, Carlsbad Varyantı
rnbqkbnr/pp2pp1p/2p3p1/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Gurgenidze Sistemi
rnbqkbnr/pp2pp1p/2pp2p1/8/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Rat Savunması	Rat Savunması, Hızlandırılmış Gurgenidze
rnbqkbnr/pp2pp1p/3p2p1/2pP4/8/2N5/PPP1PPPP/R1BQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Old Benoni, Schmid Varyantı
rnbqkbnr/pp2pp1p/3p2p1/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Ejderha Varyantı, Hızlandırılmış Ejderha
rnbqkbnr/pp2pp1p/3p2p1/8/4P3/2N2N2/PP3PPP/R1BQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Kabul Edilen Smith-Morra Gambiti, Fianchetto Savunması
rnbqkbnr/pp2ppp1/2p4p/8/3PN3/8/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Finnish Varyantı
rnbqkbnr/pp2pppp/2p5/1P1p4/4P3/8/P1PP1PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Labahn Atağı, Double Gambiti
rnbqkbnr/pp2pppp/2p5/3P4/3P4/8/PP2PPPP/RNBQKBNR b KQkq	Slav Savunması	Slav Savunması, Değişim Varyantı
rnbqkbnr/pp2pppp/2p5/3P4/3P4/8/PPP2PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Değişim Varyantı
rnbqkbnr/pp2pppp/2p5/3P4/8/8/PPPP1PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Blackburne-Kloosterboer Gambiti
rnbqkbnr/pp2pppp/2p5/3p2P1/8/8/PPPPPPBP/RNBQK1NR b KQkq	Grob Açılışı	Grob Açılışı, Spike Atağı
rnbqkbnr/pp2pppp/2p5/3p4/2P1P3/8/PP1P1PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Hızlandırılmış Panov Atağı
rnbqkbnr/pp2pppp/2p5/3p4/2P5/1P3N2/P2PPPPP/RNBQKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Bogoljubow Varyantı
rnbqkbnr/pp2pppp/2p5/3p4/2P5/4PN2/PP1P1PPP/RNBQKB1R b KQkq	Réti Açılışı	Réti Açılışı, Anglo-Slav Varyantı, Gurevich Sistemi
rnbqkbnr/pp2pppp/2p5/3p4/2PP4/2N5/PP2PPPP/R1BQKBNR b KQkq	Slav Savunması	Slav Savunması
rnbqkbnr/pp2pppp/2p5/3p4/2PP4/5N2/PP2PPPP/RNBQKB1R b KQkq	Slav Savunması	Slav Savunması, Modern Devam Yolu
rnbqkbnr/pp2pppp/2p5/3p4/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Slav Savunması	Slav Savunması
rnbqkbnr/pp2pppp/2p5/3p4/2PPP3/8/PP3PPP/RNBQKBNR b KQkq	Slav Savunması	Slav Savunması, Diemer Gambiti
rnbqkbnr/pp2pppp/2p5/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması
rnbqkbnr/pp2pppp/2p5/3p4/3PP3/4B3/PPP2PPP/RN1QKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Mieses Gambiti
rnbqkbnr/pp2pppp/2p5/3p4/3PP3/5P2/PPP3PP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Maróczy Varyantı
rnbqkbnr/pp2pppp/2p5/3p4/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması
rnbqkbnr/pp2pppp/2p5/3p4/3PP3/8/PPPN1PPP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Modern Varyant
rnbqkbnr/pp2pppp/2p5/3p4/4P3/2N2N2/PPPP1PPP/R1BQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İki At Atağı
rnbqkbnr/pp2pppp/2p5/3p4/4P3/2N2Q2/PPPP1PPP/R1B1KBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Goldman Varyantı
rnbqkbnr/pp2pppp/2p5/3p4/4P3/2N4P/PPPP1PP1/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, St. Patrick Atağı
rnbqkbnr/pp2pppp/2p5/3p4/4P3/2N5/PPPP1PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması
rnbqkbnr/pp2pppp/2p5/3p4/4P3/3P1N2/PPP2PPP/RNBQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Endgame Offer
rnbqkbnr/pp2pppp/2p5/3p4/6P1/8/PPPPPPBP/RNBQK1NR w KQkq	Grob Açılışı	Grob Açılışı, Reddedilen Grob Gambiti
rnbqkbnr/pp2pppp/2p5/3p4/8/6P1/PPPPPPBP/RNBQK1NR w KQkq	Macar Açılışı	Macar Açılışı, Slav Dizilişi
rnbqkbnr/pp2pppp/2p5/3p4/PP6/8/1BPPPPPP/RN1QKBNR b KQkq	Polonya Açılışı	Polonya Açılışı, Myers Varyantı
rnbqkbnr/pp2pppp/2p5/3pP3/2P5/8/PP1P1PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Toikkanen Gambiti
rnbqkbnr/pp2pppp/2p5/3pP3/3P4/8/PPP2PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı
rnbqkbnr/pp2pppp/2p5/6B1/4p3/2NP4/PPP2PPP/R2QKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Scorpion-Horus Gambiti
rnbqkbnr/pp2pppp/2p5/6N1/3Pp3/8/PPP2PPP/RNBQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Ulysses Gambiti
rnbqkbnr/pp2pppp/2p5/6N1/4p3/2N5/PPPP1PPP/R1BQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Hector Gambiti
rnbqkbnr/pp2pppp/2p5/6N1/4p3/3P4/PPP2PPP/RNBQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Dinic Gambiti
rnbqkbnr/pp2pppp/2p5/7Q/4p3/1B6/PPPP1PPP/RNB1K1NR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Hillbilly Atağı, Schaeffer Gambiti
rnbqkbnr/pp2pppp/2p5/8/2BPp3/2N5/PPP2PPP/R1BQK1NR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, von Hennig Gambiti
rnbqkbnr/pp2pppp/2p5/8/2p3P1/1P6/P2PPPBP/RNBQK1NR b KQkq	Grob Açılışı	Grob Açılışı, Grob Gambiti, Richter-Grob Gambiti
rnbqkbnr/pp2pppp/2p5/8/2pP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Slav Savunması	Slav Savunması
rnbqkbnr/pp2pppp/2p5/8/2pPP3/2N5/PP3PPP/R1BQKBNR b KQkq	Slav Savunması	Slav Savunması, Slav Gambiti, Alekhine Atağı
rnbqkbnr/pp2pppp/2p5/8/3PN3/8/PPP2PPP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Ana Devam Yolu
rnbqkbnr/pp2pppp/2p5/8/3Pp3/2N2P2/PPP3PP/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Rasa-Studier Gambiti
rnbqkbnr/pp2pppp/2p5/8/3Pp3/2N5/PPP2PPP/R1BQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması
rnbqkbnr/pp2pppp/2p5/8/4p1P1/2NP4/PPP2P1P/R1BQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Spike Varyantı, Scorpion-Grob Gambiti
rnbqkbnr/pp2pppp/2pp4/8/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Anglo-Slav Açılışı
rnbqkbnr/pp2pppp/3p4/1Bp5/4P3/5N2/PPPP1PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Moscow Varyantı
rnbqkbnr/pp2pppp/3p4/2p5/1P2P3/5N2/P1PP1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Wing Gambiti, Deferred Varyantı
rnbqkbnr/pp2pppp/3p4/2p5/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması
rnbqkbnr/pp2pppp/3p4/2p5/4P3/2P2N2/PP1P1PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Gecikmiş Alapin Varyantı, d6 ile
rnbqkbnr/pp2pppp/3p4/2p5/4P3/3B1N2/PPPP1PPP/RNBQK2R b KQkq	Sicilya Savunması	Sicilya Savunması, Kopec Sistemi
rnbqkbnr/pp2pppp/3p4/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Modern Variations
rnbqkbnr/pp2pppp/3p4/2pP4/8/8/PPP1PPPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Old Benoni
rnbqkbnr/pp2pppp/3p4/8/3QP3/5N2/PPP2PPP/RNB1KB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Chekhover Varyantı
rnbqkbnr/pp2pppp/3p4/8/3pP3/2P2N2/PP3PPP/RNBQKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Modern Variations, Tartakower
rnbqkbnr/pp2pppp/3p4/8/3pP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması
rnbqkbnr/pp2pppp/8/2P5/2Pp4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Austrian Atağı, Salvio Karşı Gambiti
rnbqkbnr/pp2pppp/8/2Pp4/5B2/8/PPP1PPPP/RN1QKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Hızlandırılmış Londra Sistemi, Kabul Edilen Steinitz Karşı Gambiti
rnbqkbnr/pp2pppp/8/2p5/1PPp4/4PN2/P2P1PPP/RNBQKB1R b KQkq	Réti Açılışı	Réti Açılışı, Ters Blumenfeld Gambiti
rnbqkbnr/pp2pppp/8/2p5/1PPp4/5N2/P2PPPPP/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, İlerleme Varyantı, Michel Gambiti
rnbqkbnr/pp2pppp/8/2p5/2p5/1P2PN2/P2P1PPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Pachman Gambiti
rnbqkbnr/pp2pppp/8/2p5/2p5/1PN2N2/P2PPPPP/R1BQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Regina-Nu Gambiti
rnbqkbnr/pp2pppp/8/2p5/2pP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Gunsberg Savunması
rnbqkbnr/pp2pppp/8/2p5/2pPP3/8/PP3PPP/RNBQKBNR w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Central Varyantı, Rubinstein Savunması
rnbqkbnr/pp2pppp/8/2p5/3Pp3/2N5/PPP2PPP/R1BQKBNR w KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Ters Albin Karşı Gambiti
rnbqkbnr/pp2pppp/8/2p5/3PpB2/8/PPP2PPP/RN1QKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Hızlandırılmış Londra Sistemi, Steinitz Karşı Gambiti, Kabul Edilen Morris Karşı Gambiti
rnbqkbnr/pp2pppp/8/2p5/3pNP2/8/PPPPP1PP/R1BQKBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Melleby Gambiti
rnbqkbnr/pp2pppp/8/2p5/4pP2/5N2/PPPP2PP/RNBQKB1R w KQkq	Bird Açılışı	Bird Açılışı, Hollanda Varyantı, Batavo Gambiti
rnbqkbnr/pp2pppp/8/2pp4/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Austrian Savunması
rnbqkbnr/pp2pppp/8/2pp4/3P1B2/8/PPP1PPPP/RN1QKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Hızlandırılmış Londra Sistemi, Steinitz Karşı Gambiti
rnbqkbnr/pp2pppp/8/2pp4/3P4/2N5/PPP1PPPP/R1BQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı, Irish Gambiti
rnbqkbnr/pp2pppp/8/2pp4/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Krause Varyantı
rnbqkbnr/pp2pppp/8/2pp4/3PP2P/8/PPP2PP1/RNBQKBNR b KQkq	Kádas Açılışı	Kádas Açılışı, Myers Varyantı
rnbqkbnr/pp2pppp/8/2pp4/3PPB2/8/PPP2PPP/RN1QKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Hızlandırılmış Londra Sistemi, Steinitz Karşı Gambiti, Morris Karşı Gambiti
rnbqkbnr/pp2pppp/8/2pp4/4P3/1P3N2/P1PP1PPP/RNBQKB1R b KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Norfolk Gambiti
rnbqkbnr/pp2pppp/8/2pp4/4P3/1P6/PBPP1PPP/RN1QKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, Euwe Atağı, Prins Gambiti
rnbqkbnr/pp2pppp/8/2pp4/4PP2/2N5/PPPP2PP/R1BQKBNR b KQkq	Sicilya Savunması	Sicilya Savunması, McDonnell Atağı, Toilet Varyantı
rnbqkbnr/pp2pppp/8/2pp4/8/5NP1/PPPPPP1P/RNBQKB1R w KQkq	Şah Hint Atağı	Şah Hint Atağı, Sicilian Varyantı
rnbqkbnr/pp2pppp/8/2pp4/8/5NP1/PPPPPPBP/RNBQK2R b KQkq	Şah Hint Atağı	Şah Hint Atağı, Sicilian Varyantı
rnbqkbnr/pp2pppp/8/2pp4/8/6P1/PPPPPPBP/RNBQK1NR w KQkq	Macar Açılışı	Macar Açılışı, Ters Modern Savunma
rnbqkbnr/pp2pppp/8/2ppP3/3P4/8/PPP2PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, İlerleme Varyantı, Botvinnik-Carls Savunması
rnbqkbnr/pp2pppp/8/3p4/2PP4/8/PP3PPP/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Panov Atağı
rnbqkbnr/pp2pppp/8/3p4/3P1B2/8/PPP2PPP/RN1QKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Değişim Varyantı
rnbqkbnr/pp2pppp/8/3p4/3P2P1/8/PPP2P1P/RNBQKBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Değişim Varyantı, Bulla Atağı
rnbqkbnr/pp2pppp/8/3p4/3P4/8/PPP2PPP/RNBQKBNR w KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Değişim Varyantı
rnbqkbnr/pp2pppp/8/3p4/3p3P/2P2N2/PP2PPP1/RNBQKB1R b KQkq	Kádas Açılışı	Kádas Açılışı, Kádas Gambiti
rnbqkbnr/pp2pppp/8/3p4/3p4/5NP1/PPP1PPBP/RNBQK2R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chandler Gambiti
rnbqkbnr/pp2pppp/8/3p4/3pP3/2P5/PP3PPP/RNBQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Reddedilen Smith-Morra Gambiti, Scandinavian Dizilişi
rnbqkbnr/pp2pppp/8/3p4/4P3/1Q6/PP1P1PPP/RNB1KBNR b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Hızlandırılmış Panov Atağı, Van Weersel Atağı
rnbqkbnr/pp2pppp/8/3pN3/8/8/PPPP1PPP/RNBQKB1R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Apocalypse Atağı
rnbqkbnr/pp3ppp/2P5/4p3/8/8/PPPP1PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Kloosterboer Gambiti
rnbqkbnr/pp3ppp/2p1p3/3p4/2P5/5NP1/PP1PPP1P/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Kurajica Savunması
rnbqkbnr/pp3ppp/2p1p3/3p4/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Hızlandırılmış Move Order
rnbqkbnr/pp3ppp/2p1p3/3p4/2PPP3/2N5/PP3PPP/R1BQKBNR b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Marshall Gambiti
rnbqkbnr/pp3ppp/2p1p3/6B1/2pP4/2N2N2/PP2PPPP/R2QKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Noteboom Varyantı, Anti-Noteboom Varyantı
rnbqkbnr/pp3ppp/2p1p3/8/2PPp3/2N2P2/PP4PP/R1BQKBNR b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Gunderam Gambiti
rnbqkbnr/pp3ppp/2p1p3/8/2pP4/2N2N2/PP2PPPP/R1BQKB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Noteboom Varyantı
rnbqkbnr/pp3ppp/2p1p3/8/2pP4/2N2NP1/PP2PP1P/R1BQKB1R b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Noteboom Varyantı, Anti-Noteboom Gambiti
rnbqkbnr/pp3ppp/2p5/3B4/4Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Anderssen Varyantı
rnbqkbnr/pp3ppp/2p5/3Pp3/5P2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Nimzowitsch-Marshall Karşı Gambiti
rnbqkbnr/pp3ppp/2p5/3pp3/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Slav Savunması	Slav Savunması, Winawer Karşı Gambiti
rnbqkbnr/pp3ppp/2p5/3pp3/2PPP3/2N5/PP3PPP/R1BQKBNR b KQkq	Slav Savunması	Slav Savunması, Winawer Karşı Gambiti, Anti-Winawer Gambiti
rnbqkbnr/pp3ppp/2p5/3pp3/6P1/7P/PPPPPPB1/RNBQK1NR w KQkq	Grob Açılışı	Grob Açılışı, Keene Savunması
rnbqkbnr/pp3ppp/2p5/8/2BpP3/5N2/PPP3PP/RNBQK2R b KQkq	Caro-Kann Savunması	Caro-Kann Savunması, Maróczy Varyantı, Maróczy Gambiti
rnbqkbnr/pp3ppp/2pp4/4p3/2P5/2N3P1/PP1PPP1P/R1BQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Keres Savunması
rnbqkbnr/pp3ppp/3p4/2pPp3/4P3/8/PPP2PPP/RNBQKBNR w KQkq	Benoni Savunması	Benoni Savunması, Semi-Benoni
rnbqkbnr/pp3ppp/4p3/2PpP3/8/8/PPP2PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Steinitz Varyantı
rnbqkbnr/pp3ppp/4p3/2pp4/2P5/5NP1/PP1PPP1P/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması, Catalan Savunması
rnbqkbnr/pp3ppp/4p3/2pp4/2PP4/2N5/PP2PPPP/R1BQKBNR w KQkq	Tarrasch Savunması	Tarrasch Savunması
rnbqkbnr/pp3ppp/4p3/2pp4/2PP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tarrasch Savunması, Pseudo-Tarrasch
rnbqkbnr/pp3ppp/4p3/2pp4/3PP3/2N5/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Marshall Gambiti
rnbqkbnr/pp3ppp/4p3/2pp4/3PP3/2P5/PP1N1PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Açık Sistemi, Süchting Devam Yolu
rnbqkbnr/pp3ppp/4p3/2pp4/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Sicilya Savunması	Sicilya Savunması, Marshall Counterattack
rnbqkbnr/pp3ppp/4p3/2pp4/3PP3/5N2/PPPN1PPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Açık Sistemi, Euwe-Keres Devam Yolu
rnbqkbnr/pp3ppp/4p3/2pp4/3PP3/8/PPPN1PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Açık Sistemi
rnbqkbnr/pp3ppp/4p3/2pp4/4P3/2N3P1/PPPP1P1P/R1BQKBNR w KQkq	Sicilya Savunması	Sicilya Savunması, Kapalı, Korchnoi Savunması
rnbqkbnr/pp3ppp/4p3/2ppP3/1P1P4/8/P1P2PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Frenkel Gambiti
rnbqkbnr/pp3ppp/4p3/2ppP3/1P6/5N2/P1PP1PPP/RNBQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Wing Gambiti
rnbqkbnr/pp3ppp/4p3/2ppP3/3P2Q1/8/PPP2PPP/RNB1KBNR b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Nimzowitsch Atağı
rnbqkbnr/pp3ppp/4p3/2ppP3/3P4/2P5/PP3PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı
rnbqkbnr/pp3ppp/4p3/2ppP3/3P4/5N2/PPP2PPP/RNBQKB1R b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Nimzowitsch Sistemi
rnbqkbnr/pp3ppp/4p3/2ppP3/3P4/8/PPP2PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı
rnbqkbnr/pp3ppp/4p3/3P4/3p4/2N5/PP2PPPP/R1BQKBNR w KQkq	Tarrasch Savunması	Tarrasch Savunması, Schara Gambiti
rnbqkbnr/pp3ppp/4p3/3pP3/3p2Q1/5N2/PPP2PPP/RNB1KB1R b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Nimzowitsch Gambiti
rnbqkbnr/pp3ppp/4p3/3pP3/3p4/3B1N2/PPP2PPP/RNBQK2R b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı, Ruisdonk Gambiti
rnbqkbnr/pp3ppp/4p3/8/2Bp4/5N2/PPPN1PPP/R1BQK2R w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Eliskases Varyantı
rnbqkbnr/pp3ppp/8/2p1P3/2Pp4/5N2/PP2PPPP/RNBQKB1R w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Tartakower Savunması
rnbqkbnr/pp3ppp/8/2pp2B1/3P4/5N2/PP2PPPP/RN1QKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tarrasch Savunması, Pseudo-Tarrasch Bishop Atağı
rnbqkbnr/pp3ppp/8/2pp4/3P4/2N2N2/PP2PPPP/R1BQKB1R b KQkq	Tarrasch Savunması	Tarrasch Savunması, İki At Varyantı
rnbqkbnr/pp3ppp/8/2pp4/3P4/2N5/PP2PPPP/R1BQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Tarrasch Savunması
rnbqkbnr/pp3ppp/8/2pp4/3P4/8/PPPN1PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Açık Sistemi
rnbqkbnr/pp3ppp/8/2pp4/3PP3/2N5/PP3PPP/R1BQKBNR b KQkq	Tarrasch Savunması	Tarrasch Savunması, Marshall Gambiti
rnbqkbnr/pp3ppp/8/3p4/2pP4/5N2/PPPN1PPP/R1BQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Açık Sistemi, Advance Devam Yolu
rnbqkbnr/pp4pp/2p1p3/3p1p2/2PP2P1/2N1P3/PP3P1P/R1BQKBNR b KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Anti-Noteboom, Stonewall Varyantı, Portisch Gambiti
rnbqkbnr/pp4pp/2p1p3/3p1p2/2PP4/2N1P3/PP3PPP/R1BQKBNR w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Anti-Noteboom, Stonewall Varyantı
rnbqkbnr/pp4pp/2p1pp2/6B1/2pP4/2N2N2/PP2PPPP/R2QKB1R w KQkq	Semi-Slav Savunması	Semi-Slav Savunması, Noteboom Varyantı, Anti-Noteboom Varyantı, Belyavsky Devam Yolu
rnbqkbnr/ppp1p1pp/3p4/5p2/2P1P3/5N2/PP1P1PPP/RNBQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Dutch Varyantı, Chabanon Gambiti
rnbqkbnr/ppp1p1pp/3p4/5p2/3P2P1/3Q4/PPP1PP1P/RNB1KBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Manhattan Gambiti, Anti-Modern
rnbqkbnr/ppp1p1pp/3p4/5p2/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Rat Savunması	Rat Savunması, Balogh Savunması
rnbqkbnr/ppp1p1pp/8/3p1p2/3P1P2/8/PPP1P1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, Double Duck Dizilişi
rnbqkbnr/ppp1p1pp/8/3p1p2/3P2P1/3Q4/PPP1PP1P/RNB1KBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Manhattan Gambiti, Anti-Stonewall
rnbqkbnr/ppp1p1pp/8/3p1p2/3P4/2N5/PPP1PPPP/R1BQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Veresov Atağı, Hollanda Sistemi
rnbqkbnr/ppp1p1pp/8/3p1p2/3PP3/2N5/PPP2PPP/R1BQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Kingfisher Gambiti
rnbqkbnr/ppp1p1pp/8/3p4/3PP1p1/2N5/PPP2P1P/R1BQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Krejcik Gambiti, Tate Gambiti
rnbqkbnr/ppp1p1pp/8/5p2/2pPP3/8/PP3PPP/RNBQKBNR w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Schwartz Savunması
rnbqkbnr/ppp1p1pp/8/5p2/3Pp3/2N5/PPP2PPP/R1BQKBNR w KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Netherlands Varyantı
rnbqkbnr/ppp1pp1p/3p2p1/8/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Rossolimo Varyantı
rnbqkbnr/ppp1pp1p/6p1/3p4/8/5NP1/PPPPPP1P/RNBQKB1R w KQkq	Şah Hint Atağı	Şah Hint Atağı, Double Fianchetto
rnbqkbnr/ppp1pp1p/6p1/8/3Pp3/2P2P2/PP4PP/RNBQKBNR b KQkq	Barnes Açılışı	Barnes Açılışı, Gedult Gambiti
rnbqkbnr/ppp1pp1p/8/3p2p1/5P2/2N5/PPPPP1PP/R1BQKBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Warsteiner Gambiti
rnbqkbnr/ppp1pp1p/8/3p2p1/8/5NP1/PPPPPP1P/RNBQKB1R w KQkq	Macar Açılışı	Macar Açılışı, Wiedenhagen-Beta Gambiti
rnbqkbnr/ppp1pp1p/8/6p1/1PPp4/5N2/P2PPPPP/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, İlerleme Varyantı, Navara Gambiti
rnbqkbnr/ppp1ppp1/8/3p3P/8/8/PPPPPPBP/RNBQK1NR b KQkq	Grob Açılışı	Grob Açılışı, Grob Gambiti, Basman Gambiti
rnbqkbnr/ppp1ppp1/8/3p3p/3P4/2N5/PPP1PPPP/R1BQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı, Shropshire Savunması
rnbqkbnr/ppp1ppp1/8/7p/4p1P1/2N5/PPPP1P1P/R1BQKBNR w KQkq	Grob Açılışı	Grob Açılışı, Zilbermints Gambiti, Schiller Savunması
rnbqkbnr/ppp1pppp/3p4/8/2PP4/8/PP2PPPP/RNBQKBNR b KQkq	Eski Hint Savunması	Eski Hint Savunması
rnbqkbnr/ppp1pppp/3p4/8/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı
rnbqkbnr/ppp1pppp/3p4/8/3PP3/8/PPP2PPP/RNBQKBNR b KQkq	Pirc Savunması	Pirc Savunması
rnbqkbnr/ppp1pppp/3p4/8/4P1P1/8/PPPP1P1P/RNBQKBNR b KQkq	Rat Savunması	Rat Savunması, Spike Atağı
rnbqkbnr/ppp1pppp/3p4/8/4P2P/8/PPPP1PP1/RNBQKBNR b KQkq	Rat Savunması	Rat Savunması, Petruccioli Atağı
rnbqkbnr/ppp1pppp/3p4/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Pirc Savunması	Pirc Savunması
rnbqkbnr/ppp1pppp/3p4/8/4PP2/8/PPPP2PP/RNBQKBNR b KQkq	Rat Savunması	Rat Savunması, Harmonist
rnbqkbnr/ppp1pppp/3p4/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Pirc Invitation
rnbqkbnr/ppp1pppp/8/3P4/4p3/2N2P2/PPP3PP/R1BQKBNR b KQkq	Nimzowitsch Savunması	Nimzowitsch Savunması, Scandinavian Varyantı, Bogoljubow Varyantı, Richter Gambiti
rnbqkbnr/ppp1pppp/8/3p2B1/3P4/8/PPP1PPPP/RN1QKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Levitsky Atağı
rnbqkbnr/ppp1pppp/8/3p4/1P2P3/8/P1PP1PPP/RNBQKBNR b KQkq	İskandinav Savunması	İskandinav Savunması, Zilbermints Gambiti
rnbqkbnr/ppp1pppp/8/3p4/1P6/5N2/P1PPPPPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Santasiere Folly
rnbqkbnr/ppp1pppp/8/3p4/1P6/8/P1PPPPPP/RNBQKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, d5 ile
rnbqkbnr/ppp1pppp/8/3p4/2P2P2/8/PP1PP1PP/RNBQKBNR b KQkq	Bird Açılışı	Bird Açılışı, Sturm Gambiti
rnbqkbnr/ppp1pppp/8/3p4/2P5/5N2/PP1PPPPP/RNBQKB1R b KQkq	Réti Açılışı	Réti Açılışı
rnbqkbnr/ppp1pppp/8/3p4/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Scandinavian Savunması
rnbqkbnr/ppp1pppp/8/3p4/2PP4/8/PP2PPPP/RNBQKBNR b KQkq	Vezir Gambiti	Vezir Gambiti
rnbqkbnr/ppp1pppp/8/3p4/3P1B2/8/PPP1PPPP/RN1QKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Hızlandırılmış Londra Sistemi
rnbqkbnr/ppp1pppp/8/3p4/3P1P2/8/PPP1P1PP/RNBQKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Mason Atağı
rnbqkbnr/ppp1pppp/8/3p4/3P2P1/8/PPP1PP1P/RNBQKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Zurich Gambiti
rnbqkbnr/ppp1pppp/8/3p4/3P4/2N5/PPP1PPPP/R1BQKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı
rnbqkbnr/ppp1pppp/8/3p4/3P4/3Q4/PPP1PPPP/RNB1KBNR b KQkq	Amazon Atağı	Amazon Atağı
rnbqkbnr/ppp1pppp/8/3p4/3P4/4P3/PPP2PPP/RNBQKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı
rnbqkbnr/ppp1pppp/8/3p4/3P4/5N2/PPP1PPPP/RNBQKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Zukertort Varyantı
rnbqkbnr/ppp1pppp/8/3p4/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı
rnbqkbnr/ppp1pppp/8/3p4/3PP3/8/PPP2PPP/RNBQKBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti
rnbqkbnr/ppp1pppp/8/3p4/4P3/1P6/P1PP1PPP/RNBQKBNR b KQkq	İskandinav Savunması	İskandinav Savunması
rnbqkbnr/ppp1pppp/8/3p4/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Tennison Gambiti
rnbqkbnr/ppp1pppp/8/3p4/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması
rnbqkbnr/ppp1pppp/8/3p4/4PP2/8/PPPP2PP/RNBQKBNR b KQkq	Bird Açılışı	Bird Açılışı, Williams Gambiti
rnbqkbnr/ppp1pppp/8/3p4/5P2/8/PPPPP1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, Hollanda Varyantı
rnbqkbnr/ppp1pppp/8/3p4/5PP1/8/PPPPP2P/RNBQKBNR b KQkq	Bird Açılışı	Bird Açılışı, Hollanda Varyantı, Dudweiler Gambiti
rnbqkbnr/ppp1pppp/8/3p4/6P1/8/PPPPPPBP/RNBQK1NR b KQkq	Grob Açılışı	Grob Açılışı, Grob Gambiti
rnbqkbnr/ppp1pppp/8/3p4/7P/7R/PPPPPPP1/RNBQKBN1 b Qkq	Kádas Açılışı	Kádas Açılışı, Beginner Tuzağı
rnbqkbnr/ppp1pppp/8/3p4/8/1P3N2/P1PPPPPP/RNBQKB1R b KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Klasik Varyant
rnbqkbnr/ppp1pppp/8/3p4/8/1P6/P1PPPPPP/RNBQKBNR w KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Klasik Varyant
rnbqkbnr/ppp1pppp/8/3p4/8/2N2N2/PPPPPPPP/R1BQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Ters Meksika Savunması
rnbqkbnr/ppp1pppp/8/3p4/8/3P1N2/PPP1PPPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Old Indian Atağı
rnbqkbnr/ppp1pppp/8/3p4/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı
rnbqkbnr/ppp1pppp/8/3p4/8/5N2/PPPPPPPP/RNBQKBR1 b Qkq	Zukertort Açılışı	Zukertort Açılışı, Ampel Varyantı
rnbqkbnr/ppp1pppp/8/3p4/8/5NP1/PPPPPP1P/RNBQKB1R b KQkq	Şah Hint Atağı	Şah Hint Atağı
rnbqkbnr/ppp1pppp/8/3p4/8/BP6/P1PPPPPP/RN1QKBNR b KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Graz Atağı
rnbqkbnr/ppp1pppp/8/3p4/P7/5N2/1PPPPPPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, The Potato
rnbqkbnr/ppp1pppp/8/8/2B1p3/2N5/PPPP1PPP/R1BQK1NR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Hector Gambiti
rnbqkbnr/ppp1pppp/8/8/2BPp3/8/PPP2PPP/RNBQK1NR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Fritz Atağı
rnbqkbnr/ppp1pppp/8/8/2Pp4/5N2/PP1PPPPP/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, İlerleme Varyantı
rnbqkbnr/ppp1pppp/8/8/2Pp4/5N2/PP1PPPPP/RNBQKBR1 b Qkq	Réti Açılışı	Réti Açılışı, Penguin Varyantı
rnbqkbnr/ppp1pppp/8/8/2p5/5N2/PP1PPPPP/RNBQKB1R w KQkq	Réti Açılışı	Réti Açılışı, Réti (kabul)
rnbqkbnr/ppp1pppp/8/8/2pP4/4P3/PP3PPP/RNBQKBNR b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Old Varyantı
rnbqkbnr/ppp1pppp/8/8/2pP4/5N2/PP2PPPP/RNBQKB1R b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Normal Varyant
rnbqkbnr/ppp1pppp/8/8/2pP4/8/PP2PPPP/RNBQKBNR w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti
rnbqkbnr/ppp1pppp/8/8/2pPP3/8/PP3PPP/RNBQKBNR b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Saduleto Varyantı
rnbqkbnr/ppp1pppp/8/8/3Pp3/4B3/PPP2PPP/RN1QKBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Diemer-Rosenberg Atağı
rnbqkbnr/ppp1pppp/8/8/3Pp3/5P2/PPP3PP/RNBQKBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Blackmar Gambiti
rnbqkbnr/ppp1pppp/8/8/4p1P1/2N5/PPPP1P1P/R1BQKBNR b KQkq	Grob Açılışı	Grob Açılışı, Zilbermints Gambiti
rnbqkbnr/ppp1pppp/8/8/4p3/2N2P2/PPPP2PP/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Dougherty Gambiti
rnbqkbnr/ppp1pppp/8/8/4p3/2NP4/PPP2PPP/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Dunst-Perrenet Gambiti
rnbqkbnr/ppp1pppp/8/8/8/2N5/PPPP1PPP/R1BQKBNR w KQkq	İskandinav Savunması	İskandinav Savunması, Valencian Varyantı
rnbqkbnr/ppp1pppp/8/8/Q1pP4/8/PP2PPPP/RNB1KBNR b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Hızlandırılmış Mannheim Varyantı
rnbqkbnr/ppp2p1p/3p2p1/8/3NP3/8/PPP2PPP/RNBQKB1R w KQkq	Philidor Savunması	Philidor Savunması, Larsen Varyantı
rnbqkbnr/ppp2p1p/3p4/4N3/4PppP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Kolisch Savunması
rnbqkbnr/ppp2p1p/8/3p4/2B1Ppp1/5N2/PPPP2PP/RNBQ1RK1 w kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Muzio Gambiti, Brentano Savunması
rnbqkbnr/ppp2p1p/8/3pN3/4PppP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Brentano Savunması
rnbqkbnr/ppp2ppp/3p4/4P3/8/8/PPP1PPPP/RNBQKBNR w KQkq	Englund Gambiti	Englund Gambiti, Hartlaub-Charlick Gambiti
rnbqkbnr/ppp2ppp/3p4/4p3/1P6/8/PBPPPPPP/RN1QKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Çek Savunması
rnbqkbnr/ppp2ppp/3p4/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R b KQkq	Philidor Savunması	Philidor Savunması
rnbqkbnr/ppp2ppp/3p4/4p3/2P5/2N2N2/PP1PPPPP/R1BQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı
rnbqkbnr/ppp2ppp/3p4/4p3/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Rat Savunması	Rat Savunması, English Rat
rnbqkbnr/ppp2ppp/3p4/4p3/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Vos Gambiti
rnbqkbnr/ppp2ppp/3p4/4p3/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Philidor Savunması	Philidor Savunması
rnbqkbnr/ppp2ppp/3p4/4p3/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Maróczy Savunması
rnbqkbnr/ppp2ppp/3p4/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Philidor Savunması	Philidor Savunması
rnbqkbnr/ppp2ppp/3p4/4p3/4PP2/2N5/PPPP2PP/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı, Omaha Gambiti
rnbqkbnr/ppp2ppp/3p4/8/1P2Pp2/5N2/P1PP2PP/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Fischer Savunması, Schulder Gambiti
rnbqkbnr/ppp2ppp/3p4/8/2BpP3/5N2/PPP2PPP/RNBQK2R b KQkq	Philidor Savunması	Philidor Savunması, Morphy Gambiti
rnbqkbnr/ppp2ppp/3p4/8/3NP3/8/PPP2PPP/RNBQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Değişim Varyantı
rnbqkbnr/ppp2ppp/3p4/8/3pP3/2P2N2/PP3PPP/RNBQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Bird Gambiti
rnbqkbnr/ppp2ppp/3p4/8/3pP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Philidor Savunması	Philidor Savunması, Değişim Varyantı
rnbqkbnr/ppp2ppp/3p4/8/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Fischer Savunması
rnbqkbnr/ppp2ppp/3pp3/8/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Rat Savunması	Rat Savunması, Small Center Savunması
rnbqkbnr/ppp2ppp/4p3/3P4/3P4/8/PPP2PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Değişim Varyantı
rnbqkbnr/ppp2ppp/4p3/3P4/8/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Scandinavian Savunması, Löhn Gambiti
rnbqkbnr/ppp2ppp/4p3/3p4/2P5/5N2/PP1PPPPP/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması
rnbqkbnr/ppp2ppp/4p3/3p4/2PP4/2N5/PP2PPPP/R1BQKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Queen Knight Varyantı
rnbqkbnr/ppp2ppp/4p3/3p4/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti
rnbqkbnr/ppp2ppp/4p3/3p4/2PPP3/8/PP3PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Diemer-Duhm Gambiti
rnbqkbnr/ppp2ppp/4p3/3p4/3P1B2/2N5/PPP1PPPP/R2QKBNR b KQkq	Rapport-Jobava Sistemi	Rapport-Jobava Sistemi, e6 ile
rnbqkbnr/ppp2ppp/4p3/3p4/3P1B2/5N2/PPP1PPPP/RN1QKB1R b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Londra Sistemi, e6 ile
rnbqkbnr/ppp2ppp/4p3/3p4/3P4/2N5/PPP1PPPP/R1BQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı
rnbqkbnr/ppp2ppp/4p3/3p4/3PP3/2N5/PPP2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Paulsen Varyantı
rnbqkbnr/ppp2ppp/4p3/3p4/3PP3/3B4/PPP2PPP/RNBQK1NR b KQkq	Fransız Savunması	Fransız Savunması, Schlechter Varyantı
rnbqkbnr/ppp2ppp/4p3/3p4/3PP3/4B3/PPP2PPP/RN1QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Alapin Gambiti
rnbqkbnr/ppp2ppp/4p3/3p4/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Perseus Gambiti
rnbqkbnr/ppp2ppp/4p3/3p4/3PP3/7N/PPP2PPP/RNBQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Morphy Gambiti
rnbqkbnr/ppp2ppp/4p3/3p4/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması
rnbqkbnr/ppp2ppp/4p3/3p4/3PP3/8/PPPN1PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı
rnbqkbnr/ppp2ppp/4p3/3p4/4P3/1P6/PBPP1PPP/RN1QKBNR b KQkq	Fransız Savunması	Fransız Savunması, Horwitz Atağı, Papa-Ticulat Gambiti
rnbqkbnr/ppp2ppp/4p3/3p4/4P3/2N2N2/PPPP1PPP/R1BQKB1R b KQkq	Fransız Savunması	Fransız Savunması, İki At Varyantı
rnbqkbnr/ppp2ppp/4p3/3p4/4PP2/2N5/PPPP2PP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Pelikan Varyantı
rnbqkbnr/ppp2ppp/4p3/3p4/8/6P1/PPPPPPBP/RNBQK1NR w KQkq	Macar Açılışı	Macar Açılışı, Catalan Dizilişi
rnbqkbnr/ppp2ppp/4p3/3pP3/3P4/8/PPP2PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, İlerleme Varyantı
rnbqkbnr/ppp2ppp/4p3/4N3/3Pp3/8/PPP2PPP/RNBQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Carlson Gambiti
rnbqkbnr/ppp2ppp/4p3/8/2PPp3/8/PP3PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Kabul Edilen Diemer-Duhm Gambiti
rnbqkbnr/ppp2ppp/4p3/8/2pP4/5N2/PP2PPPP/RNBQKB1R w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Rosenthal Varyantı
rnbqkbnr/ppp2ppp/4p3/8/3Pp3/2N5/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Rubinstein Varyantı
rnbqkbnr/ppp2ppp/4p3/8/4pP2/5N2/PPPP2PP/RNBQKB1R w KQkq	Fransız Savunması	Fransız Savunması, La Bourdonnais Varyantı, Reuter Gambiti
rnbqkbnr/ppp2ppp/8/1B1P4/4pP2/8/PPPP2PP/RNBQK1NR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Anderssen Atağı
rnbqkbnr/ppp2ppp/8/3P4/3N4/8/PPP2PPP/RNBQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Paulsen Atağı
rnbqkbnr/ppp2ppp/8/3P4/4p3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Elephant Gambiti	Elephant Gambiti, Paulsen Karşı Gambiti
rnbqkbnr/ppp2ppp/8/3P4/4pP2/3P4/PPP3PP/RNBQKBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Charousek Gambiti
rnbqkbnr/ppp2ppp/8/3P4/4pP2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Staunton Devam Yolu
rnbqkbnr/ppp2ppp/8/3P4/5p2/5N2/PPPP2PP/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Modern Savunma
rnbqkbnr/ppp2ppp/8/3P4/5p2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Modern Transfer
rnbqkbnr/ppp2ppp/8/3Pp3/5P2/8/PPPP2PP/RNBQKBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Kabul Edilen Falkbeer Karşı Gambiti
rnbqkbnr/ppp2ppp/8/3p4/2B1P3/8/PB3PPP/RN1QK1NR w KQkq	Kabul Edilen Danimarka Gambiti	Kabul Edilen Danimarka Gambiti, Schlechter Savunması
rnbqkbnr/ppp2ppp/8/3p4/2B1Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Bledow Varyantı
rnbqkbnr/ppp2ppp/8/3p4/2PP4/8/PP3PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Değişim Varyantı, Monte Carlo Varyantı
rnbqkbnr/ppp2ppp/8/3p4/3P4/2N5/PPP2PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Değişim Varyantı
rnbqkbnr/ppp2ppp/8/3p4/3P4/5N2/PPP2PPP/RNBQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Değişim Varyantı
rnbqkbnr/ppp2ppp/8/3p4/3PPp2/8/PPP1Q1PP/RNB1KBNR w KQkq	Fransız Savunması	Fransız Savunması, Hoffmann Gambiti
rnbqkbnr/ppp2ppp/8/3p4/3p2P1/2P5/PP2PPBP/RNBQK1NR b KQkq	Grob Açılışı	Grob Açılışı, Grob Gambiti, Keres Gambiti
rnbqkbnr/ppp2ppp/8/3p4/3pP3/2P5/PP3PPP/RNBQKBNR w KQkq	Reddedilen Danimarka Gambiti	Reddedilen Danimarka Gambiti, Sörensen Savunması
rnbqkbnr/ppp2ppp/8/3p4/4P3/1Q6/PP1P1PPP/RNB1KBNR b KQkq	Fransız Savunması	Fransız Savunması, Orthoschnapp Gambiti
rnbqkbnr/ppp2ppp/8/3p4/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Modern Savunma
rnbqkbnr/ppp2ppp/8/3p4/5p2/2N1PN2/PPPP2PP/R1BQKB1R b KQkq	Van't Kruijs Açılışı	Van't Kruijs Açılışı, Keoni-Hiva Gambiti, Ekolu Varyantı
rnbqkbnr/ppp2ppp/8/3pp3/1P6/6P1/P1PPPPBP/RNBQK1NR b KQkq	Macar Açılışı	Macar Açılışı, Bücker Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/2B1P3/8/PPPP1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Khan Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/2P1P3/8/PP1P1PPP/RNBQKBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Bavarian Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/2P3P1/8/PP1PPPBP/RNBQK1NR b KQkq	Grob Açılışı	Grob Açılışı, Spike, Hurst Atağı
rnbqkbnr/ppp2ppp/8/3pp3/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/3P4/2N5/PPP1PPPP/R1BQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Chigorin Varyantı, Shaviliuk Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Beyer Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/3PPP2/8/PPP3PP/RNBQKBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Hinrichsen Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Elephant Gambiti	Elephant Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/4PP2/2N5/PPPP2PP/R1BQKBNR b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Milner-Barry Varyantı
rnbqkbnr/ppp2ppp/8/3pp3/4PP2/5N2/PPPP2PP/RNBQKB1R b KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti, Blackburne Atağı
rnbqkbnr/ppp2ppp/8/3pp3/4PP2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Falkbeer Karşı Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/5P2/2N5/PPPPP1PP/R1BQKBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Damhaug Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/5P2/6PN/PPPPP2P/RNBQKB1R b KQkq	Amar Açılışı	Amar Açılışı, Paris Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/8/5NP1/PPPPPP1P/RNBQKB1R w KQkq	Şah Hint Atağı	Şah Hint Atağı, Omega-Delta Gambiti
rnbqkbnr/ppp2ppp/8/3pp3/8/P6P/1PPPPPP1/RNBQKBNR w KQkq	Creepy Crawly Dizilişi	Creepy Crawly Dizilişi, Klasik Savunma
rnbqkbnr/ppp2ppp/8/4P3/2Pp4/5N2/PP2PPPP/RNBQKB1R b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Normal Devam Yolu
rnbqkbnr/ppp2ppp/8/4P3/2PpP3/8/PP3PPP/RNBQKBNR b KQkq	Reddedilen Vezir Gambiti	Reddedilen Vezir Gambiti, Albin Karşı Gambiti, Spassky Varyantı
rnbqkbnr/ppp2ppp/8/4P3/4p3/2N5/PPP2PPP/R1BQKBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Lemberger Karşı Gambiti, Endgame Varyantı
rnbqkbnr/ppp2ppp/8/4p2Q/3Pp3/2N5/PPP2PPP/R1B1KBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Lemberger Karşı Gambiti, Sneiders Atağı
rnbqkbnr/ppp2ppp/8/4p3/2BPP3/8/PP3PPP/RNBQK1NR b KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Central Varyantı, McDonnell Savunması, Somov Gambiti
rnbqkbnr/ppp2ppp/8/4p3/2p5/1P4P1/P2PPPBP/RNBQK1NR b KQkq	Macar Açılışı	Macar Açılışı, Winterberg Gambiti
rnbqkbnr/ppp2ppp/8/4p3/2pPP3/8/PP3PPP/RNBQKBNR w KQkq	Kabul Edilen Vezir Gambiti	Kabul Edilen Vezir Gambiti, Central Varyantı, McDonnell Savunması
rnbqkbnr/ppp2ppp/8/4p3/3PN3/8/PPP2PPP/R1BQKBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Lemberger Karşı Gambiti, Lange Gambiti
rnbqkbnr/ppp2ppp/8/4p3/3PN3/8/PPP2PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Rubinstein Varyantı, Ellis Gambiti
rnbqkbnr/ppp2ppp/8/4p3/3Pp3/2N1B3/PPP2PPP/R2QKBNR b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Lemberger Karşı Gambiti, Soller Atağı
rnbqkbnr/ppp2ppp/8/4p3/3Pp3/2N5/PPP1NPPP/R1BQKB1R b KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Lemberger Karşı Gambiti, Rasmussen Atağı
rnbqkbnr/ppp2ppp/8/4p3/3Pp3/2N5/PPP2PPP/R1BQKBNR w KQkq	Blackmar-Diemer Gambiti	Blackmar-Diemer Gambiti, Lemberger Karşı Gambiti
rnbqkbnr/ppp2ppp/8/4p3/3pNP2/5N2/PPPPP1PP/R1BQKB1R b KQkq	Van Geet Açılışı	Van Geet Açılışı, Pfeiffer Gambiti, Sleipnir Karşı Gambiti
rnbqkbnr/ppp2ppp/8/4p3/3pNP2/8/PPPPP1PP/R1BQKBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Pfeiffer Gambiti
rnbqkbnr/ppp2ppp/8/4p3/4N3/8/PPPP1PPP/R1BQKBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Grünfeld Savunması
rnbqkbnr/ppp2ppp/8/4p3/4NP2/8/PPPP2PP/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Grünfeld Savunması, Steiner Gambiti
rnbqkbnr/ppp2ppp/8/4p3/4p1P1/2NP4/PPP2P1P/R1BQKBNR b KQkq	Grob Açılışı	Grob Açılışı, Zilbermints Gambiti, Zilbermints-Hartlaub Gambiti
rnbqkbnr/ppp2ppp/8/4p3/4p3/1PNP4/P1P2PPP/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Gladbacher Gambiti
rnbqkbnr/ppp3pp/3p4/4pp2/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq	Philidor Savunması	Philidor Savunması, Lopez Karşı Gambiti
rnbqkbnr/ppp3pp/3p4/4pp2/3PP3/2N2N2/PPP2PPP/R1BQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Philidor Karşı Gambiti, Zukertort Varyantı
rnbqkbnr/ppp3pp/3p4/4pp2/3PP3/5N2/PPP2PPP/RNBQKB1R w KQkq	Philidor Savunması	Philidor Savunması, Philidor Karşı Gambiti
rnbqkbnr/ppp3pp/3p4/5P2/5p2/8/PPPPB1PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Tartakower Gambiti, Weiss Savunması
rnbqkbnr/ppp3pp/4P3/3p2N1/4p3/8/PPP2PPP/RNBQKB1R b KQkq	Philidor Savunması	Philidor Savunması, Philidor Karşı Gambiti, del Rio Atağı
rnbqkbnr/ppp3pp/4p3/3p1p2/3PP3/8/PPPN1PPP/R1BQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Tarrasch Varyantı, Haberditz Varyantı
rnbqkbnr/ppp3pp/8/3pN3/2B1p3/8/PPPP1PPP/RNBQK2R w KQkq	Leton Gambiti	Leton Gambiti, Mayet Atağı, Polerio-Svedenborg Varyantı
rnbqkbnr/ppp3pp/P7/3ppp2/8/4P3/1PPP1PPP/RNBQKBNR b KQkq	Ware Açılışı	Ware Açılışı, Ware Gambiti
rnbqkbnr/pppp1B1p/8/8/4Ppp1/5N2/PPPP2PP/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Lolli Gambiti
rnbqkbnr/pppp1N2/7p/8/4PppP/8/PPPP2P1/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Cotter Gambiti
rnbqkbnr/pppp1p1p/6p1/4p3/2P1P3/8/PP1P1PPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Adorjan Savunması
rnbqkbnr/pppp1p1p/8/4N3/2B1Ppp1/8/PPPP2PP/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Salvio Gambiti
rnbqkbnr/pppp1p1p/8/4N3/3PPpp1/8/PPP3PP/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Sörensen Gambiti
rnbqkbnr/pppp1p1p/8/4N3/4PppP/8/PPPP2P1/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti
rnbqkbnr/pppp1p1p/8/4p1p1/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Zilbermints Gambiti
rnbqkbnr/pppp1p1p/8/4p1p1/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Borg Savunması	Borg Savunması, Zilbermints Gambiti
rnbqkbnr/pppp1p1p/8/4p1p1/4PP2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Zilbermints Double Karşı Gambiti
rnbqkbnr/pppp1p1p/8/6N1/4PppP/8/PPPP2P1/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Allgaier Gambiti
rnbqkbnr/pppp1p1p/8/6p1/2B1Pp2/5N2/PPPP2PP/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, King Knight Gambiti
rnbqkbnr/pppp1p1p/8/6p1/2B1Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Anderssen Savunması
rnbqkbnr/pppp1p1p/8/6p1/3PPp2/5N2/PPP3PP/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Rosentreter Gambiti
rnbqkbnr/pppp1p1p/8/6p1/4Pp1P/5N2/PPPP2P1/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, King Knight Gambiti
rnbqkbnr/pppp1p1p/8/6p1/4Pp2/2N2N2/PPPP2PP/R1BQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Quaade Gambiti
rnbqkbnr/pppp1p1p/8/6p1/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, King Knight Gambiti
rnbqkbnr/pppp1p1p/8/8/2B1Ppp1/2N2N2/PPPP2PP/R1BQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, McDonnell Gambiti
rnbqkbnr/pppp1p1p/8/8/2B1Ppp1/5N2/PPPP2PP/RNBQ1RK1 b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Muzio Gambiti, Wild Muzio Gambiti
rnbqkbnr/pppp1p1p/8/8/2B1PppP/5N2/PPPP2P1/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Avustralya Gambiti
rnbqkbnr/pppp1p1p/8/8/2BPPB2/5p2/PPP3PP/RN1QK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kotov Gambiti
rnbqkbnr/pppp1p1p/8/8/2BPPp2/5Q2/PPP3PP/RNB1K2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Ghulam-Kassim Gambiti
rnbqkbnr/pppp1p1p/8/8/2BPPpp1/5N2/PPP3PP/RNBQK2R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Ghulam-Kassim Gambiti
rnbqkbnr/pppp1p1p/8/8/3PPBp1/5N2/PPP3PP/RN1QKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Rosentreter Gambiti, Testa Varyantı
rnbqkbnr/pppp1p1p/8/8/3PPpp1/2N2N2/PPP3PP/R1BQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Rosentreter Gambiti, Sörensen Gambiti
rnbqkbnr/pppp1p2/8/4N2p/4PppP/8/PPPP2P1/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Kieseritzky Gambiti, Long Whip
rnbqkbnr/pppp1pp1/7p/4p3/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Carr Savunması	Carr Savunması, Zilbermints Gambiti
rnbqkbnr/pppp1pp1/7p/8/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Becker Savunması
rnbqkbnr/pppp1pp1/8/4p2p/2P5/6P1/PP1PPP1P/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Drill Varyantı
rnbqkbnr/pppp1pp1/8/7p/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Wagenbach Savunması
rnbqkbnr/pppp1ppp/4p3/1B6/4P3/8/PPPP1PPP/RNBQK1NR b KQkq	Fransız Savunması	Fransız Savunması, Bird Invitation
rnbqkbnr/pppp1ppp/4p3/4P3/8/8/PPPP1PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Steinitz Atağı
rnbqkbnr/pppp1ppp/4p3/8/1P2P3/8/P1PP1PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Banzai-Leong Gambiti
rnbqkbnr/pppp1ppp/4p3/8/2P1P3/8/PP1P1PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Steiner Varyantı
rnbqkbnr/pppp1ppp/4p3/8/2P5/5N2/PP1PPPPP/RNBQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması
rnbqkbnr/pppp1ppp/4p3/8/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Agincourt Savunması
rnbqkbnr/pppp1ppp/4p3/8/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Horwitz Savunması	Horwitz Savunması
rnbqkbnr/pppp1ppp/4p3/8/3PP3/8/PPP2PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Normal Varyant
rnbqkbnr/pppp1ppp/4p3/8/4P3/1P6/P1PP1PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Horwitz Atağı
rnbqkbnr/pppp1ppp/4p3/8/4P3/2N5/PPPP1PPP/R1BQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Queen Knight
rnbqkbnr/pppp1ppp/4p3/8/4P3/3P4/PPP2PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Şah Hint Atağı
rnbqkbnr/pppp1ppp/4p3/8/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq	Fransız Savunması	Fransız Savunması, Knight Varyantı
rnbqkbnr/pppp1ppp/4p3/8/4P3/6P1/PPPP1P1P/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Réti-Spielmann Atağı
rnbqkbnr/pppp1ppp/4p3/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması
rnbqkbnr/pppp1ppp/4p3/8/4P3/8/PPPPQPPP/RNB1KBNR b KQkq	Fransız Savunması	Fransız Savunması, Chigorin Varyantı
rnbqkbnr/pppp1ppp/4p3/8/4PP2/8/PPPP2PP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, La Bourdonnais Varyantı
rnbqkbnr/pppp1ppp/4p3/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Vezir Gambiti Invitation
rnbqkbnr/pppp1ppp/8/1B2p3/4P3/5N2/PPPP1PPP/RNBQK2R w KQkq	İspanyol Açılışı	İspanyol Açılışı, Retreat Varyantı
rnbqkbnr/pppp1ppp/8/1B2p3/4P3/8/PPPP1PPP/RNBQK1NR b KQkq	Portekiz Açılışı	Portekiz Açılışı
rnbqkbnr/pppp1ppp/8/1B6/4Pp2/8/PPPP2PP/RNBQK1NR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Schurig Gambiti, Bb5 ile
rnbqkbnr/pppp1ppp/8/3Pp3/8/8/PPP1PPPP/RNBQKBNR b KQkq	Reddedilen Englund Gambiti	Reddedilen Englund Gambiti
rnbqkbnr/pppp1ppp/8/4N3/3Pp3/8/PPP1PPPP/RNBQKB1R b KQkq	Reddedilen Englund Gambiti	Reddedilen Englund Gambiti, Ters Mokele Mbembe
rnbqkbnr/pppp1ppp/8/4p2Q/4P3/8/PPPP1PPP/RNB1KBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Wayward Queen Atağı
rnbqkbnr/pppp1ppp/8/4p3/1P6/P7/2PPPPPP/RNBQKBNR b KQkq	Polonya Açılışı	Polonya Açılışı, Bugayev Atağı
rnbqkbnr/pppp1ppp/8/4p3/2B1P3/8/PPPP1PPP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı
rnbqkbnr/pppp1ppp/8/4p3/2P1P3/8/PP1P1PPP/RNBQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, The Whale
rnbqkbnr/pppp1ppp/8/4p3/2P5/2N5/PP1PPPPP/R1BQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Ters Sicilian
rnbqkbnr/pppp1ppp/8/4p3/2P5/5N2/PP1PPPPP/RNBQKB1R b KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Nimzowitsch Varyantı
rnbqkbnr/pppp1ppp/8/4p3/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı
rnbqkbnr/pppp1ppp/8/4p3/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Horwitz Savunması	Horwitz Savunması, Zilbermints Gambiti
rnbqkbnr/pppp1ppp/8/4p3/3P4/4P3/PPP2PPP/RNBQKBNR b KQkq	Reddedilen Englund Gambiti	Reddedilen Englund Gambiti, Ters French
rnbqkbnr/pppp1ppp/8/4p3/3P4/5N2/PPP1PPPP/RNBQKB1R b KQkq	Reddedilen Englund Gambiti	Reddedilen Englund Gambiti, Ters Alekhine
rnbqkbnr/pppp1ppp/8/4p3/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Englund Gambiti	Englund Gambiti
rnbqkbnr/pppp1ppp/8/4p3/3PP3/8/PPP2PPP/RNBQKBNR b KQkq	Merkez Açılışı	Merkez Açılışı
rnbqkbnr/pppp1ppp/8/4p3/4P3/1P6/P1PP1PPP/RNBQKBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı
rnbqkbnr/pppp1ppp/8/4p3/4P3/2N5/PPPP1PPP/R1BQKBNR b KQkq	Viyana Açılışı	Viyana Açılışı
rnbqkbnr/pppp1ppp/8/4p3/4P3/2P5/PP1P1PPP/RNBQKBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, MacLeod Atağı
rnbqkbnr/pppp1ppp/8/4p3/4P3/3B4/PPPP1PPP/RNBQK1NR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Tortoise Açılışı
rnbqkbnr/pppp1ppp/8/4p3/4P3/3P4/PPP2PPP/RNBQKBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Leonardis Varyantı
rnbqkbnr/pppp1ppp/8/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq	Şah Atı Açılışı	Şah Atı Açılışı
rnbqkbnr/pppp1ppp/8/4p3/4P3/5P2/PPPP2PP/RNBQKBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, King Head Açılışı
rnbqkbnr/pppp1ppp/8/4p3/4P3/5Q2/PPPP1PPP/RNB1KBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Napoleon Atağı
rnbqkbnr/pppp1ppp/8/4p3/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı
rnbqkbnr/pppp1ppp/8/4p3/4P3/8/PPPPKPPP/RNBQ1BNR b kq	Bongcloud Atağı	Bongcloud Atağı
rnbqkbnr/pppp1ppp/8/4p3/4P3/8/PPPPNPPP/RNBQKB1R b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Alapin Açılışı
rnbqkbnr/pppp1ppp/8/4p3/4P3/P7/1PPP1PPP/RNBQKBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Mengarini Açılışı
rnbqkbnr/pppp1ppp/8/4p3/4PP2/8/PPPP2PP/RNBQKBNR b KQkq	Şah Gambiti	Şah Gambiti
rnbqkbnr/pppp1ppp/8/4p3/5P2/2N5/PPPPP1PP/R1BQKBNR b KQkq	Bird Açılışı	Bird Açılışı, From Gambiti, Bahr Gambiti
rnbqkbnr/pppp1ppp/8/4p3/5P2/8/PPPPP1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, From Gambiti
rnbqkbnr/pppp1ppp/8/4p3/8/1P6/P1PPPPPP/RNBQKBNR w KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Modern Varyant
rnbqkbnr/pppp1ppp/8/4p3/8/2N5/PPPPPPPP/R1BQKBNR w KQkq	Van Geet Açılışı	Van Geet Açılışı, Ters Nimzowitsch
rnbqkbnr/pppp1ppp/8/4p3/8/3P4/PPP1PPPP/RNBQKBNR w KQkq	Mieses Açılışı	Mieses Açılışı, Ters Rat
rnbqkbnr/pppp1ppp/8/4p3/8/3P4/PPPNPPPP/R1BQKBNR b KQkq	Valencia Açılışı	Valencia Açılışı
rnbqkbnr/pppp1ppp/8/4p3/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Ross Gambiti
rnbqkbnr/pppp1ppp/8/4p3/8/5NP1/PPPPPP1P/RNBQKB1R b KQkq	Macar Açılışı	Macar Açılışı, Ters Alekhine
rnbqkbnr/pppp1ppp/8/4p3/8/5P2/PPPPPKPP/RNBQ1BNR b kq	Barnes Açılışı	Barnes Açılışı, Hammerschlag
rnbqkbnr/pppp1ppp/8/4p3/8/P1N5/1PPPPPPP/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Battambang Varyantı
rnbqkbnr/pppp1ppp/8/4p3/8/P6P/1PPPPPP1/RNBQKBNR b KQkq	Global Açılışı	Global Açılışı
rnbqkbnr/pppp1ppp/8/4p3/P6P/8/1PPPPPP1/RNBQKBNR b KQkq	Ware Açılışı	Ware Açılışı, Crab Varyantı
rnbqkbnr/pppp1ppp/8/4p3/P7/R7/1PPPPPPP/1NBQKBNR b Kkq	Ware Açılışı	Ware Açılışı, Meadow Hay Tuzağı
rnbqkbnr/pppp1ppp/8/7Q/4Pp2/8/PPPP2PP/RNB1KBNR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Carrera Gambiti
rnbqkbnr/pppp1ppp/8/8/2B1Pp2/8/PPPP2PP/RNBQK1NR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti
rnbqkbnr/pppp1ppp/8/8/2BpP3/8/PPP2PPP/RNBQK1NR b KQkq	Merkez Açılışı	Merkez Açılışı, von der Lasa Gambiti
rnbqkbnr/pppp1ppp/8/8/2P1p3/5N2/PP1PPPPP/RNBQKB1R w KQkq	İngiliz Açılışı	İngiliz Açılışı, King English Varyantı, Nimzowitsch-Flohr Varyantı
rnbqkbnr/pppp1ppp/8/8/3PPp2/8/PPP3PP/RNBQKBNR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Villemson Gambiti
rnbqkbnr/pppp1ppp/8/8/3Pp3/5N2/PPP1PPPP/RNBQKB1R w KQkq	Reddedilen Englund Gambiti	Reddedilen Englund Gambiti, Ters Krebs
rnbqkbnr/pppp1ppp/8/8/3Pp3/8/PPP1PPPP/RNBQKBNR b KQkq	Reddedilen Englund Gambiti	Reddedilen Englund Gambiti, Ters Brooklyn
rnbqkbnr/pppp1ppp/8/8/3QP3/8/PPP2PPP/RNB1KBNR b KQkq	Merkez Açılışı	Merkez Açılışı
rnbqkbnr/pppp1ppp/8/8/3p3P/2P5/PP2PPP1/RNBQKBNR b KQkq	Kádas Açılışı	Kádas Açılışı, Kádas Gambiti
rnbqkbnr/pppp1ppp/8/8/3pP3/2P5/PP3PPP/RNBQKBNR b KQkq	Danimarka Gambiti	Danimarka Gambiti
rnbqkbnr/pppp1ppp/8/8/3pP3/3B4/PPP2PPP/RNBQK1NR b KQkq	Merkez Açılışı	Merkez Açılışı, Ross Gambiti
rnbqkbnr/pppp1ppp/8/8/3pP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Merkez Açılışı	Merkez Açılışı, Kieseritzky Varyantı
rnbqkbnr/pppp1ppp/8/8/3pP3/8/PPP2PPP/RNBQKBNR w KQkq	Merkez Açılışı (kabul)	Merkez Açılışı (kabul)
rnbqkbnr/pppp1ppp/8/8/3pPP2/8/PPP3PP/RNBQKBNR b KQkq	Merkez Açılışı	Merkez Açılışı, Halasz-McDonnell Gambiti
rnbqkbnr/pppp1ppp/8/8/4P3/2p5/PP3PPP/RNBQKBNR w KQkq	Kabul Edilen Danimarka Gambiti	Kabul Edilen Danimarka Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp1P/8/PPPP2P1/RNBQKBNR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Stamma Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp2/1P6/P1PP2PP/RNBQKBNR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Orsini Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp2/2N5/PPPP2PP/R1BQKBNR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Mason-Keres Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp2/3B4/PPPP2PP/RNBQK1NR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Schurig Gambiti, Bd3 ile
rnbqkbnr/pppp1ppp/8/8/4Pp2/5N2/PPPP2PP/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, King Knight Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp2/5Q2/PPPP2PP/RNB1KBNR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Breyer Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp2/6P1/PPPP3P/RNBQKBNR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Gaga Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp2/7N/PPPP2PP/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Eisenberg Varyantı
rnbqkbnr/pppp1ppp/8/8/4Pp2/8/PPPP1KPP/RNBQ1BNR b kq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Tumbleweed
rnbqkbnr/pppp1ppp/8/8/4Pp2/8/PPPP2PP/RNBQKBNR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp2/8/PPPPB1PP/RNBQK1NR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Tartakower Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp2/8/PPPPN1PP/RNBQKB1R b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Paris Gambiti
rnbqkbnr/pppp1ppp/8/8/4Pp2/8/PPPPQ1PP/RNB1KBNR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Basman Gambiti
rnbqkbnr/pppp1ppp/8/8/4PpQ1/8/PPPP2PP/RNB1KBNR b KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Dodo Varyantı
rnbqkbnr/pppp1ppp/8/8/4p2N/6P1/PPPPPP1P/RNBQKB1R b KQkq	Macar Açılışı	Macar Açılışı, Ters Norwegian Savunması
rnbqkbnr/pppp2pp/4p3/5P2/3P4/8/PPP2PPP/RNBQKBNR b KQkq	Fransız Savunması	Fransız Savunması, Kabul Edilen Franco-Hiva Gambiti
rnbqkbnr/pppp2pp/4p3/5p2/2PP4/2N5/PP2PPPP/R1BQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Rubinstein Varyantı
rnbqkbnr/pppp2pp/4p3/5p2/2PP4/8/PP2PPPP/RNBQKBNR w KQkq	Hollanda Savunması	Hollanda Savunması, Klasik Varyant
rnbqkbnr/pppp2pp/4p3/5p2/2PPP3/8/PP3PPP/RNBQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Bellon Gambiti
rnbqkbnr/pppp2pp/4p3/5p2/3P1BP1/8/PPP1PP1P/RN1QKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Senechaud Gambiti
rnbqkbnr/pppp2pp/4p3/5p2/3P2P1/3Q4/PPP1PP1P/RNB1KBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Manhattan Gambiti, Anti-Classical Devam Yolu
rnbqkbnr/pppp2pp/4p3/5p2/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Franco-Hiva Gambiti
rnbqkbnr/pppp2pp/4p3/5p2/4P3/1P6/PBPP1PPP/RN1QKBNR b KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Ringelbach Gambiti
rnbqkbnr/pppp2pp/4p3/5p2/4P3/3P4/PPP2PPP/RNBQKBNR w KQkq	Fransız Savunması	Fransız Savunması, Şah Hint Atağı, Franco-Hiva Gambiti
rnbqkbnr/pppp2pp/4p3/5p2/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Fransız Savunması	Fransız Savunması, Knight Varyantı, Franco-Hiva Gambiti
rnbqkbnr/pppp2pp/5p2/1P2p3/8/8/PBPPPPPP/RN1QKBNR b KQkq	Polonya Açılışı	Polonya Açılışı, Bugayev İlerleme Varyantı
rnbqkbnr/pppp2pp/5p2/4P3/8/8/PPP1PPPP/RNBQKBNR w KQkq	Englund Gambiti	Englund Gambiti, Soller Gambiti
rnbqkbnr/pppp2pp/5p2/4P3/8/8/PPPPP1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, Lasker Gambiti
rnbqkbnr/pppp2pp/5p2/4p3/1P2P3/8/PBPP1PPP/RN1QKBNR b KQkq	Polonya Açılışı	Polonya Açılışı, Tartakower Gambiti
rnbqkbnr/pppp2pp/5p2/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Damiano Savunması
rnbqkbnr/pppp2pp/8/4pP2/8/5N2/PPPP1PPP/RNBQKB1R b KQkq	Kabul Edilen Leton Gambiti	Kabul Edilen Leton Gambiti
rnbqkbnr/pppp2pp/8/4pp2/1P2P3/5N2/P1PP1PPP/RNBQKB1R b KQkq	Leton Gambiti	Leton Gambiti, Senechaud Gambiti
rnbqkbnr/pppp2pp/8/4pp2/2B1P3/3P4/PPP2PPP/RNBQK1NR b KQkq	Fil Açılışı	Fil Açılışı, Calabrese Karşı Gambiti, Jaenisch Varyantı
rnbqkbnr/pppp2pp/8/4pp2/2B1P3/5N2/PPPP1PPP/RNBQK2R b KQkq	Leton Gambiti	Leton Gambiti, Mayet Atağı
rnbqkbnr/pppp2pp/8/4pp2/2B1P3/8/PPPP1PPP/RNBQK1NR w KQkq	Fil Açılışı	Fil Açılışı, Calabrese Karşı Gambiti
rnbqkbnr/pppp2pp/8/4pp2/2P1P3/5N2/PP1P1PPP/RNBQKB1R b KQkq	Leton Gambiti	Leton Gambiti, Diepstraten Karşı Gambiti
rnbqkbnr/pppp2pp/8/4pp2/3P2P1/8/PPP1PP1P/RNBQKBNR w KQkq	Hollanda Savunması	Hollanda Savunması, Hevendehl Gambiti
rnbqkbnr/pppp2pp/8/4pp2/3P4/5N2/PPP1PPPP/RNBQKB1R w KQkq	Hollanda Savunması	Hollanda Savunması, Omega-Isis Gambiti
rnbqkbnr/pppp2pp/8/4pp2/3PP3/5N2/PPP2PPP/RNBQKB1R b KQkq	Leton Gambiti	Leton Gambiti, Mason Karşı Gambiti
rnbqkbnr/pppp2pp/8/4pp2/4P1P1/5N2/PPPP1P1P/RNBQKB1R b KQkq	Leton Gambiti	Leton Gambiti, Lobster Gambiti
rnbqkbnr/pppp2pp/8/4pp2/4P3/2N2N2/PPPP1PPP/R1BQKB1R b KQkq	Leton Gambiti	Leton Gambiti, Mlotkowski Varyantı
rnbqkbnr/pppp2pp/8/4pp2/4P3/2P5/PP1P1PPP/RNBQKBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, MacLeod Atağı, Lasa Gambiti
rnbqkbnr/pppp2pp/8/4pp2/4P3/3P4/PPP2PPP/RNBQKBNR w KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı, Clam Varyantı, Şah Gambiti Ters
rnbqkbnr/pppp2pp/8/4pp2/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq	Leton Gambiti	Leton Gambiti
rnbqkbnr/pppp2pp/8/4pp2/4PP2/8/PPPP2PP/RNBQKBNR w KQkq	Reddedilen Şah Gambiti	Reddedilen Şah Gambiti, Panteldakis Karşı Gambiti
rnbqkbnr/pppp2pp/8/5p2/2B1Pp2/8/PPPP2PP/RNBQK1NR w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Bishop Gambiti, Gianutio Gambiti
rnbqkbnr/pppp2pp/8/5p2/4Pp2/5N2/PPPP2PP/RNBQKB1R w KQkq	Kabul Edilen Şah Gambiti	Kabul Edilen Şah Gambiti, Gianutio Karşı Gambiti
rnbqkbnr/ppppp1pp/5p2/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Barnes Savunması	Barnes Savunması
rnbqkbnr/ppppp1pp/5p2/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Arctic Savunması
rnbqkbnr/ppppp1pp/8/4Pp2/3P4/8/PPP2PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Brooklyn Varyantı, Everglades Varyantı
rnbqkbnr/ppppp1pp/8/5p2/1P6/8/P1PPPPPP/RNBQKBNR w KQkq	Polonya Açılışı	Polonya Açılışı, Hollanda Savunması
rnbqkbnr/ppppp1pp/8/5p2/2P1P3/8/PP1P1PPP/RNBQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Dutch Savunması, Hickmann Gambiti
rnbqkbnr/ppppp1pp/8/5p2/2P3P1/8/PP1PPP1P/RNBQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı, Wade Gambiti
rnbqkbnr/ppppp1pp/8/5p2/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Anglo-Dutch Savunması
rnbqkbnr/ppppp1pp/8/5p2/2PP4/8/PP2PPPP/RNBQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması
rnbqkbnr/ppppp1pp/8/5p2/3P2P1/8/PPP1PP1P/RNBQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Krejcik Gambiti
rnbqkbnr/ppppp1pp/8/5p2/3P4/2N5/PPP1PPPP/R1BQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Raphael Varyantı
rnbqkbnr/ppppp1pp/8/5p2/3P4/3Q4/PPP1PPPP/RNB1KBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Alapin Varyantı
rnbqkbnr/ppppp1pp/8/5p2/3P4/6P1/PPP1PP1P/RNBQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Fianchetto Atağı
rnbqkbnr/ppppp1pp/8/5p2/3P4/7P/PPP1PPP1/RNBQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Korchnoi Atağı
rnbqkbnr/ppppp1pp/8/5p2/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Hollanda Savunması	Hollanda Savunması
rnbqkbnr/ppppp1pp/8/5p2/3PP3/8/PPP2PPP/RNBQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Staunton Gambiti
rnbqkbnr/ppppp1pp/8/5p2/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı, Lisitsyn Gambiti
rnbqkbnr/ppppp1pp/8/5p2/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Duras Gambiti	Duras Gambiti
rnbqkbnr/ppppp1pp/8/5p2/4PP2/8/PPPP2PP/RNBQKBNR b KQkq	Bird Açılışı	Bird Açılışı, Wagner-Zwitersch Gambiti
rnbqkbnr/ppppp1pp/8/5p2/6P1/8/PPPPPP1P/RNBQKBNR w KQkq	Grob Açılışı	Grob Açılışı, Alessi Gambiti
rnbqkbnr/ppppp1pp/8/5p2/8/1P6/P1PPPPPP/RNBQKBNR w KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı, Hollanda Varyantı
rnbqkbnr/ppppp1pp/8/5p2/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Hollanda Varyantı
rnbqkbnr/ppppp1pp/8/5p2/8/6P1/PPPPPP1P/RNBQKBNR w KQkq	Macar Açılışı	Macar Açılışı, Hollanda Savunması
rnbqkbnr/ppppp1pp/8/5pB1/3P4/8/PPP1PPPP/RN1QKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Hopton Atağı
rnbqkbnr/ppppp1pp/8/8/3Pp3/8/PPP2PPP/RNBQKBNR w KQkq	Hollanda Savunması	Hollanda Savunması, Kabul Edilen Staunton Gambiti
rnbqkbnr/ppppp1pp/8/8/3Pp3/8/PPPN1PPP/R1BQKBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Staunton Gambiti, American Atağı
rnbqkbnr/ppppp1pp/8/8/4p2P/3P4/PPP2PP1/RNBQKBNR b KQkq	Kádas Açılışı	Kádas Açılışı, Steinbok Gambiti
rnbqkbnr/ppppp1pp/8/8/4p3/2N2P2/PPPP2PP/R1BQKBNR b KQkq	Barnes Açılışı	Barnes Açılışı, Gedult Gambiti
rnbqkbnr/ppppp1pp/8/8/4p3/2NP4/PPP2PPP/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Kluever Gambiti
rnbqkbnr/ppppp2p/6p1/5p2/3P2P1/3Q4/PPP1PP1P/RNB1KBNR b KQkq	Hollanda Savunması	Hollanda Savunması, Manhattan Gambiti, Anti-Leningrad
rnbqkbnr/ppppp2p/6p1/5p2/3PP3/8/PPP2PPP/RNBQKBNR w KQkq	Modern Savunma	Modern Savunma, Fianchetto Gambiti
rnbqkbnr/ppppp2p/6p1/7Q/4p3/6P1/PPPP1P1P/RNB1KBNR w KQkq	Macar Açılışı	Macar Açılışı, Pachman Gambiti
rnbqkbnr/pppppp1p/6p1/8/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Great Snake Varyantı
rnbqkbnr/pppppp1p/6p1/8/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı, Modern Savunma
rnbqkbnr/pppppp1p/6p1/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Modern Savunma	Modern Savunma
rnbqkbnr/pppppp1p/6p1/8/6P1/3P4/PPP1PP1P/RNBQKBNR b KQkq	Mieses Açılışı	Mieses Açılışı, Myers Spike Atağı
rnbqkbnr/pppppp1p/6p1/8/6P1/N7/PPPPPP1P/R1BQKBNR b KQkq	Sodium Atağı	Sodium Atağı, Chenoboskion Varyantı
rnbqkbnr/pppppp1p/6p1/8/7P/2N5/PPPPPPP1/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı, Myers Atağı
rnbqkbnr/pppppp1p/6p1/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Kingside Fianchetto
rnbqkbnr/pppppp1p/6p1/8/8/6P1/PPPPPP1P/RNBQKBNR w KQkq	Macar Açılışı	Macar Açılışı, Simetrik Varyant
rnbqkbnr/pppppp1p/8/6p1/2P5/8/PP1PPPPP/RNBQKBNR w KQkq	İngiliz Açılışı	İngiliz Açılışı, Myers Savunması
rnbqkbnr/pppppp1p/8/6p1/3P4/8/PPP1PPPP/RNBQKBNR w KQkq	Borg Savunması	Borg Savunması, Borg Gambiti
rnbqkbnr/pppppp1p/8/6p1/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Borg Savunması	Borg Savunması
rnbqkbnr/pppppp1p/8/6p1/5P2/8/PPPPP1PP/RNBQKBNR w KQkq	Bird Açılışı	Bird Açılışı, Hobbs Gambiti
rnbqkbnr/pppppp1p/8/6p1/5PP1/8/PPPPP2P/RNBQKBNR b KQkq	Grob Açılışı	Grob Açılışı, Double Grob, Coca-Cola Gambiti
rnbqkbnr/pppppp1p/8/6p1/6P1/8/PPPPPP1P/RNBQKBNR w KQkq	Grob Açılışı	Grob Açılışı, Double Grob
rnbqkbnr/pppppp1p/8/6p1/7P/8/PPPPPPP1/RNBQKBNR w KQkq	Kádas Açılışı	Kádas Açılışı, Schneider Gambiti
rnbqkbnr/pppppp1p/8/6p1/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Herrstrom Gambiti
rnbqkbnr/pppppp1p/8/6p1/8/6P1/PPPPPP1P/RNBQKBNR w KQkq	Macar Açılışı	Macar Açılışı, Myers Savunması
rnbqkbnr/pppppp2/7p/6p1/5P2/5N2/PPPPP1PP/RNBQKB1R w KQkq	Bird Açılışı	Bird Açılışı, Hobbs-Zilbermints Gambiti
rnbqkbnr/pppppp2/7p/8/3PP1pP/8/PPP2PP1/RNBQKBNR w KQkq	Borg Savunması	Borg Savunması, Troon Gambiti
rnbqkbnr/ppppppp1/7p/8/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Carr Savunması	Carr Savunması
rnbqkbnr/ppppppp1/7p/8/8/5N2/PPPPPPPP/RNBQKB1R w KQkq	Zukertort Açılışı	Zukertort Açılışı, Basman Savunması
rnbqkbnr/ppppppp1/8/7p/4P3/8/PPPP1PPP/RNBQKBNR w KQkq	Goldsmith Savunması	Goldsmith Savunması
rnbqkbnr/ppppppp1/8/7p/6P1/7P/PPPPPP2/RNBQKBNR b KQkq	Clemenz Açılışı	Clemenz Açılışı, Spike Lee Gambiti
rnbqkbnr/ppppppp1/8/7p/8/6P1/PPPPPP1P/RNBQKBNR w KQkq	Lasker Simul Special	Lasker Simul Special
rnbqkbnr/ppppppp1/8/8/7p/5NP1/PPPPPP1P/RNBQKB1R w KQkq	Macar Açılışı	Macar Açılışı, Van Kuijk Gambiti
rnbqkbnr/pppppppp/8/3P4/8/8/PPP1PPPP/RNBQKBNR w KQkq	Montevideo Savunması	Montevideo Savunması
rnbqkbnr/pppppppp/8/3PP3/8/8/PPP2PPP/RNBQKBNR w KQkq	Zaire Savunması	Zaire Savunması
rnbqkbnr/pppppppp/8/4P3/8/8/PPPP1PPP/RNBQKBNR w KQkq	Alekhine Savunması	Alekhine Savunması, Brooklyn Varyantı
rnbqkbnr/pppppppp/8/8/1P6/8/P1PPPPPP/RNBQKBNR b KQkq	Polonya Açılışı	Polonya Açılışı
rnbqkbnr/pppppppp/8/8/2P5/8/PP1PPPPP/RNBQKBNR b KQkq	İngiliz Açılışı	İngiliz Açılışı
rnbqkbnr/pppppppp/8/8/3P4/8/PPP1PPPP/RNBQKBNR b KQkq	Vezir Piyonu Açılışı	Vezir Piyonu Açılışı
rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq	Şah Piyonu Açılışı	Şah Piyonu Açılışı
rnbqkbnr/pppppppp/8/8/5P2/8/PPPPP1PP/RNBQKBNR b KQkq	Bird Açılışı	Bird Açılışı
rnbqkbnr/pppppppp/8/8/6P1/8/PPPPPP1P/RNBQKBNR b KQkq	Grob Açılışı	Grob Açılışı
rnbqkbnr/pppppppp/8/8/7P/8/PPPPPPP1/RNBQKBNR b KQkq	Kádas Açılışı	Kádas Açılışı
rnbqkbnr/pppppppp/8/8/8/1P6/P1PPPPPP/RNBQKBNR b KQkq	Nimzo-Larsen Atağı	Nimzo-Larsen Atağı
rnbqkbnr/pppppppp/8/8/8/2N5/PPPPPPPP/R1BQKBNR b KQkq	Van Geet Açılışı	Van Geet Açılışı
rnbqkbnr/pppppppp/8/8/8/2P5/PP1PPPPP/RNBQKBNR b KQkq	Saragossa Açılışı	Saragossa Açılışı
rnbqkbnr/pppppppp/8/8/8/3P4/PPP1PPPP/RNBQKBNR b KQkq	Mieses Açılışı	Mieses Açılışı
rnbqkbnr/pppppppp/8/8/8/4P3/PPPP1PPP/RNBQKBNR b KQkq	Van't Kruijs Açılışı	Van't Kruijs Açılışı
rnbqkbnr/pppppppp/8/8/8/5N2/PPPPPPPP/RNBQKB1R b KQkq	Zukertort Açılışı	Zukertort Açılışı
rnbqkbnr/pppppppp/8/8/8/5P2/PPPPP1PP/RNBQKBNR b KQkq	Barnes Açılışı	Barnes Açılışı
rnbqkbnr/pppppppp/8/8/8/6P1/PPPPPP1P/RNBQKBNR b KQkq	Macar Açılışı	Macar Açılışı
rnbqkbnr/pppppppp/8/8/8/7N/PPPPPPPP/RNBQKB1R b KQkq	Amar Açılışı	Amar Açılışı
rnbqkbnr/pppppppp/8/8/8/7P/PPPPPPP1/RNBQKBNR b KQkq	Clemenz Açılışı	Clemenz Açılışı
rnbqkbnr/pppppppp/8/8/8/N7/PPPPPPPP/R1BQKBNR b KQkq	Sodium Atağı	Sodium Atağı
rnbqkbnr/pppppppp/8/8/8/P7/1PPPPPPP/RNBQKBNR b KQkq	Anderssen Açılışı	Anderssen Açılışı
rnbqkbnr/pppppppp/8/8/P7/8/1PPPPPPP/RNBQKBNR b KQkq	Ware Açılışı	Ware Açılışı
rnbqr1k1/1p3pbp/p2p1np1/2pP4/P3PP2/2N5/1P1NB1PP/R1BQK2R b KQ	Benoni Savunması	Benoni Savunması, Dört Piyon Atağı, Ana Devam Yolu
rnbqr1k1/pp3pbp/3p1np1/2pP4/4P3/2N2N2/PP2BPPP/R1BQ1RK1 w -	Benoni Savunması	Benoni Savunması, Klasik Varyant, Czerniak Savunması
rnbqr1k1/pp3pbp/3p1np1/2pP4/4P3/2N5/PP1NBPPP/R1BQ1RK1 b -	Benoni Savunması	Benoni Savunması, Klasik Varyant, Czerniak Savunması, Tal Devam Yolu
rnbqr1k1/pp3pbp/3p1np1/2pP4/4PP2/2N2N2/PP2B1PP/R1BQK2R w KQ	Benoni Savunması	Benoni Savunması, Dört Piyon Atağı, Ana Devam Yolu
rnbr2k1/pp2ppbp/5np1/2B5/2P1P3/2N2P2/PP4PP/R3KBNR b KQ	Şah Hint Savunması	Şah Hint Savunması, Sämisch Varyantı, Kabul Edilen Sämisch Gambiti
rnq1kb1r/pp3ppp/4pn2/3p1b2/3P4/NQ2PN2/PP1B1PPP/R3KB1R b KQkq	Slav Savunması	Slav Savunması, Quiet Varyantı, Landau Varyantı
rqb1kbnr/1p1p1ppp/pBn1p3/1N6/4P3/2N5/PPP2PPP/R2QKB1R b KQkq	Sicilya Savunması	Sicilya Savunması, Taimanov Varyantı, Bastrikov Varyantı, Ponomariov Gambiti
"""
