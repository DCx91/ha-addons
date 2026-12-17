# Changelog

## [4.3.2](https://github.com/cedya77/aiometadata/compare/v4.3.1...v4.3.2) (2026-12-15)


### Bug Fixes

* **cache:** leave expiring keys to Redis instead of a scheduled cleanup ([0d133f8](https://github.com/cedya77/aiometadata/commit/0d133f8fabfd241274d5bfe6eb837dac222a8672))
* **dashboard:** keep the settings menu below the header while scrolling ([e326f21](https://github.com/cedya77/aiometadata/commit/e326f213a499f1db46ccceea637bc48b6363d6f1))
* **jellyfin:** ask IntroDB and PublicMetaDB for skip markers on anime played by Kitsu or MAL id ([32720a5](https://github.com/cedya77/aiometadata/commit/32720a5883059a4a2103b12e0874244d3b909839))


### Performance Improvements

* **cache:** decode cached values without a new Buffer per read ([4e62405](https://github.com/cedya77/aiometadata/commit/4e624056b61e290a311faa09a13e97be7790514d))
* **compression:** compress brotli responses with a 256 KB window ([3a8f665](https://github.com/cedya77/aiometadata/commit/3a8f6656ff7e0b37469c8fef23fe58a9e8199e78))
* **manifest:** read the config from the config cache ([fd496a7](https://github.com/cedya77/aiometadata/commit/fd496a764fd2e0916d2b68b8d1e5f1c8990346ee))
* **responses:** send JSON from pooled buffers instead of a new Buffer per response ([0a9ae2c](https://github.com/cedya77/aiometadata/commit/0a9ae2c21c3dfdf530011313636162688669187c))

## [4.3.1](https://github.com/cedya77/aiometadata/compare/v4.3.0...v4.3.1) (2026-12-13)


### Bug Fixes

* **proxy:** use HTTP/1.1 through SOCKS proxies, like every other connection ([8a18862](https://github.com/cedya77/aiometadata/commit/8a1886271197ed50572ea64313c5ac666a86f90a))

## [4.2.3](https://github.com/cedya77/aiometadata/compare/v4.2.2...v4.2.3) (2026-11-29)


### Bug Fixes

* **livetv:** give channels GenreItems that match /Genres, read genre links and drop repeated groups ([9d083ee](https://github.com/cedya77/aiometadata/commit/9d083ee2991d0effe8fba927b3c12f64dc2d29ee))
* **livetv:** read channel lists to their end so other Jellyfin clients see every group ([9d083ee](https://github.com/cedya77/aiometadata/commit/9d083ee2991d0effe8fba927b3c12f64dc2d29ee))

## [4.1.0](https://github.com/cedya77/aiometadata/compare/v4.0.0...v4.1.0) (2026-11-18)


### Features

* **ai:** let an instance send OpenRouter requests to another OpenAI-compatible API ([d640997](https://github.com/cedya77/aiometadata/commit/d640997e346596f648ff1b1bf9f32a7ac132d32f))
* **ai:** search the web through fastCRW for AI search and recommendations ([cce45cf](https://github.com/cedya77/aiometadata/commit/cce45cfeff8b1239c71a4305f87f185d1cb9af96))
* **configure:** let each end of a Discover date range be a number of days from today ([5564ab4](https://github.com/cedya77/aiometadata/commit/5564ab4b621b88c863f69bac9e13ec63005fe153))
* **jellyfin:** copy a tracker's whole watch history into the history here ([cd6993c](https://github.com/cedya77/aiometadata/commit/cd6993c8f463d7a118d5c5c23394aeebd8fbedff))
* **jellyfin:** delete one viewing of a title watched more than once ([af5e194](https://github.com/cedya77/aiometadata/commit/af5e194d13c08fa122303d6f42e4272443d87235))


### Bug Fixes

* **addons:** fetch addon, catalog and manifest links only from public hosts or ones the admin allows, with a size cap and one deadline ([961a17a](https://github.com/cedya77/aiometadata/commit/961a17ad27c93d3ca1e920802c90fd22873eb068))
* **api:** give each caller its own allowance for key tests and AI model lists ([04221e2](https://github.com/cedya77/aiometadata/commit/04221e288a111bf479edb9276eebdc2448e71fd4))
* **art:** redirect to an art fallback only on a known art host, this instance, or a fallback the server signed ([1a94f98](https://github.com/cedya77/aiometadata/commit/1a94f9827495514318bb8c2e8f9a6de1aedd50b5))
* **auth:** always sweep for sessions when revoking, and mark the index complete only after a clean backfill ([3dd6a0d](https://github.com/cedya77/aiometadata/commit/3dd6a0d3b6acfb3057e3b4835c027bb527e123d5))
* **configure:** stop phones zooming in when a field is tapped ([d06e272](https://github.com/cedya77/aiometadata/commit/d06e272e7241ea2c8415c2d62a2cbf65c3e9c48d))
* **database:** fill token_refs through runTogether so a Postgres deadlock is retried ([d3b7101](https://github.com/cedya77/aiometadata/commit/d3b7101f8c74d954563bbc32a729eb8b671d4cc6))
* **database:** find token references through an indexed table instead of scanning every configuration ([8cdce5d](https://github.com/cedya77/aiometadata/commit/8cdce5ded49dec4f6a9d40f479e94e2f277e9d2e))
* **deps:** bump undici, axios and transitive deps to patch security advisories ([1721440](https://github.com/cedya77/aiometadata/commit/172144075a70fec9909dc9ce5cad34ddc87ce00b))
* **deps:** bump undici, axios and transitive deps to patch security advisories ([d5aeeec](https://github.com/cedya77/aiometadata/commit/d5aeeeccbf574c8433eb0b441dd7dfd675686e2f))
* **discover:** start each new builder catalog without the last one's release types and episode window ([f6b7edd](https://github.com/cedya77/aiometadata/commit/f6b7edd8f66d8010b88c7b619dfec6b8956a6639))
* **discover:** with a release type picked, filter by that release's date alone ([53124d7](https://github.com/cedya77/aiometadata/commit/53124d7ec80c3eefaa75f7dbb28cfc8ca021f8b6))
* **docker:** label release and beta images AGPL-3.0-or-later AND FSL-1.1-ALv2 ([491f128](https://github.com/cedya77/aiometadata/commit/491f128e7fb1dad52b458536a430fddfe760606f))
* **images:** hold background conversion sizes, blur, brightness, contrast and position to what a background needs ([fafa5af](https://github.com/cedya77/aiometadata/commit/fafa5af13577c51e49735b0af95120968ed30fdd))
* **jellyfin:** align SyncPlay pause, buffering and queue handling with Jellyfin ([c3ee1f5](https://github.com/cedya77/aiometadata/commit/c3ee1f54ab0908ffdaf09b4a01df5c0fc61653c0))
* **jellyfin:** align SyncPlay pause, buffering and queue handling with Jellyfin ([c7665bd](https://github.com/cedya77/aiometadata/commit/c7665bd51b06f1527ef77752621f2395947972f6))
* **jellyfin:** count a movie's IMDb and TMDB ids as one title in watch history ([9c3f8af](https://github.com/cedya77/aiometadata/commit/9c3f8af1e44a9060ab35840c2d2ccd546aaba04c))
* **jellyfin:** key the alias memo by which TMDB key resolved it ([a324e3e](https://github.com/cedya77/aiometadata/commit/a324e3e64bf06af11012d8d7190ddfdc2f2ba7dd))
* **jellyfin:** list each title once in watch history when its ids fall on different pages ([289fd20](https://github.com/cedya77/aiometadata/commit/289fd205a5e6a730fd7bf5410774ac2861b11ee8))
* **jellyfin:** pass the drift source's config to episode-to-film matches and drift alias lookups ([5db1f52](https://github.com/cedya77/aiometadata/commit/5db1f52ebd397c69c0356de9f6e0043b4e941511))
* **jellyfin:** read a tracker whose comparison is behind when it is looked at, and resend writes it gave up on once it answers again ([61eb4c2](https://github.com/cedya77/aiometadata/commit/61eb4c2403486be12304243faa303bd6966ffc95))
* **jellyfin:** resolve anime episode aliases with the user's TMDB key ([cf2aa4e](https://github.com/cedya77/aiometadata/commit/cf2aa4e7ae22c67f20f6d808feb13bba026ef599))
* **jellyfin:** resolve anime episode aliases with the user's TMDB key ([dc32612](https://github.com/cedya77/aiometadata/commit/dc32612383b49bfaf4255f78c298526790f255bd))
* **jellyfin:** send cast in lists to clients that show a title without opening it ([f7b35e2](https://github.com/cedya77/aiometadata/commit/f7b35e24e7a557881e110e08dfd470a9b7ff2baf))
* **letterboxd:** accept only letterboxd.com and its subdomains as Letterboxd links ([e565199](https://github.com/cedya77/aiometadata/commit/e565199f1dbe05186529915258c38db97826d9f8))
* **outbox:** fill slots another instance's claims left free in the same pass ([8f2bd33](https://github.com/cedya77/aiometadata/commit/8f2bd33bcc57de6de7d1976c98ef81d6ad4bb491))
* **outbox:** read waiting watches from the primary so one just queued is not missed ([7c41bff](https://github.com/cedya77/aiometadata/commit/7c41bff9acc79b557a9aa93f4c47aef7dfe2e222))
* **outbox:** split the sending slots evenly between the trackers with work, and let a lone tracker use them all ([b76ffc4](https://github.com/cedya77/aiometadata/commit/b76ffc4edc63b1997d8b4a0731c1eba6c73a1870))
* **poster-cache:** refuse only the reserved parts of 192.0.0.0/16, and refuse more non-global IPv4 and IPv6 ranges ([627dea8](https://github.com/cedya77/aiometadata/commit/627dea8c6c8d8c947f80f32451a696adb3ac8978))
* **publicmetadb:** page lists by the catalog list page size ([bcd7b76](https://github.com/cedya77/aiometadata/commit/bcd7b76c6339bd349e34c711a7150c92d9a15330))
* **publicmetadb:** page lists by the catalog list page size ([62b08d3](https://github.com/cedya77/aiometadata/commit/62b08d37bd0c86a5044a28f6889950ef9db8aae7))
* **trackers:** count a deleted viewing as done when the tracker has no play near its date ([27f33eb](https://github.com/cedya77/aiometadata/commit/27f33ebdba5a033e939a1acfbd0abfef880c5e8c))


### Performance Improvements

* **auth:** stop sweeping every Redis key for sessions once the account index holds them all ([88a830f](https://github.com/cedya77/aiometadata/commit/88a830f0c0f13138b723fde1fe0d610dbe3bb911))
* **dashboard:** count configurations in SQL instead of loading every id ([b6cb893](https://github.com/cedya77/aiometadata/commit/b6cb893ab1f8f50db7db20163b0475320eeaaea6))
* **dashboard:** read the Jellyfin dashboard's configuration from the cache instead of the database on every poll ([162d6d8](https://github.com/cedya77/aiometadata/commit/162d6d83bbe93942deac7d65e34a15b0fa2a15f3))
* **jellyfin:** hold watched snapshots for 1,000 users before evicting ([881c359](https://github.com/cedya77/aiometadata/commit/881c3598ed64679dfa17bf705d9d5f55fe2d32ba))
* **jellyfin:** parse a request's sign-in header once and reuse a user's scoped configuration ([abfe87f](https://github.com/cedya77/aiometadata/commit/abfe87fa6f90f56e4bfef051c26392b5c3941c52))
* **jellyfin:** read a title's play state once for all its spellings before writing them ([187a233](https://github.com/cedya77/aiometadata/commit/187a23367945abcc64d65d6ee44017da60f48429))
* **jellyfin:** reuse a configuration's art scope when the same stored copy is reloaded ([ec9efa4](https://github.com/cedya77/aiometadata/commit/ec9efa4a6e6ab4e92c529627f06b2bc0361b124b))
* **jellyfin:** store a playing session's position in Redis at most every ten seconds ([4548d8f](https://github.com/cedya77/aiometadata/commit/4548d8f4a2498dae019030ddc34168a3030f577d))
* **movielens:** find the configurations to re-sync through token_refs instead of reading every one ([8fcda5c](https://github.com/cedya77/aiometadata/commit/8fcda5c78b7e3d9b162b43223f922e6f7492b266))
* **outbox:** claim a pass's writes in one statement ([be43fe9](https://github.com/cedya77/aiometadata/commit/be43fe9f4e0357f6eadb5e24a6cb51cb15a7f678))
* **outbox:** pick ready writes without a per-row scan of the lane ([214bcb4](https://github.com/cedya77/aiometadata/commit/214bcb4411383bf861cfd2fcb5460e6de9f0771f))
* **outbox:** queue an event's writes in one transaction ([662fbc2](https://github.com/cedya77/aiometadata/commit/662fbc2ff588be519b0bacac660cf417e209e005))
* **outbox:** read only the waiting watches when layering them over a tracker's history ([1ffe67a](https://github.com/cedya77/aiometadata/commit/1ffe67a3f9255f9aa88e360f4f3fbee00dc79b85))
* **outbox:** run one pass per burst of queued writes and find the next wake from indexes ([1fb160f](https://github.com/cedya77/aiometadata/commit/1fb160f3a3af72eae1f5a525fd0f49b79837c213))
* **outbox:** share the sending slots between trackers so one cannot hold them all ([c3da85c](https://github.com/cedya77/aiometadata/commit/c3da85c7e37f041d1a3e9769b15dccf7a4efd712))
* **tracking:** bound the per-user maps kept by the rate limiters, shelves and recovery ([60d857d](https://github.com/cedya77/aiometadata/commit/60d857dc2fff803899b6cd5fc36033c548340a60))
* **tracking:** clear a resume point once when a title is marked unwatched ([f741df8](https://github.com/cedya77/aiometadata/commit/f741df872ba6bd09467ea3406ba007a05dd6313a))
* **tracking:** find an account's failed writes and prune old activity through indexes ([3ad38b6](https://github.com/cedya77/aiometadata/commit/3ad38b6bb2bb059ad2a93b01f24c71689d624475))
* **tracking:** read the watched threshold with the configuration already loaded ([fec3694](https://github.com/cedya77/aiometadata/commit/fec369412f0efa931ed00b8a62b3b346c469a0ea))
* **tracking:** take a pushed playback event without copying the whole configuration ([ebd9cc6](https://github.com/cedya77/aiometadata/commit/ebd9cc6a9f993e238ccda94361ae0c4f87d1ef2c))
* **trakt:** find the configurations to repoint after re-auth through token_refs ([7f6ac8f](https://github.com/cedya77/aiometadata/commit/7f6ac8f14d850ce14816f4c49e7d18b5c99d08b4))

## [3.8.3](https://github.com/cedya77/aiometadata/compare/v3.8.2...v3.8.3) (2026-10-28)


### Bug Fixes

* **dashboard:** show a play under the id it was played with ([a585003](https://github.com/cedya77/aiometadata/commit/a5850036f4e47d99dacc488bfc34864f9c4ad354))
* **jellyfin:** build the episodes of a show whose Kitsu entries are all films or specials ([674126b](https://github.com/cedya77/aiometadata/commit/674126bd21a6c1e1ee3a0e962cefd5529d787498))
* **jellyfin:** count an ONA season of a show as one of its seasons ([57a8c69](https://github.com/cedya77/aiometadata/commit/57a8c694453196277cbec9991c3d0e43477631e9))
* **jellyfin:** date Next Up items by the show's latest activity ([d8e6938](https://github.com/cedya77/aiometadata/commit/d8e693818564cc35c3dd2f00f5c16d056fdf69c3))
* **jellyfin:** leave out a resume point another id of the title has since marked watched ([80240f5](https://github.com/cedya77/aiometadata/commit/80240f56683bbf5a8edcd678fdb1cb4fde8f9f2a))
* **jellyfin:** name a tracker's anime episode after the page it is watched on ([71c6ec9](https://github.com/cedya77/aiometadata/commit/71c6ec993c5bb8f47da984d90c46437974d6aaee))
* **jellyfin:** open an anime entry's episode on a show page that numbers it by IMDb id ([625bb70](https://github.com/cedya77/aiometadata/commit/625bb70821c74f524b81063eaabafdac93fdde38))
* **jellyfin:** remember for a minute that a title has no metadata ([5a8967b](https://github.com/cedya77/aiometadata/commit/5a8967b5245109f1978cf584fe8e066bf3316276))
* **jellyfin:** show Next Up under the id a show was marked with ([1fff044](https://github.com/cedya77/aiometadata/commit/1fff044ee5f3783042f7b0ea6f3917b553ac0a06))


## [3.8.3.1]

* Fixed logging verbosity config option not working
* Added password config option to password protect the instance
* Reduced peak memory use.
* Removed/replaced API key config options to prevent public exposure

## [3.8.3](https://github.com/cedya77/aiometadata/compare/v3.8.2...v3.8.3) (2026-10-28)


### Bug Fixes

* **dashboard:** show a play under the id it was played with ([a585003](https://github.com/cedya77/aiometadata/commit/a5850036f4e47d99dacc488bfc34864f9c4ad354))
* **jellyfin:** build the episodes of a show whose Kitsu entries are all films or specials ([674126b](https://github.com/cedya77/aiometadata/commit/674126bd21a6c1e1ee3a0e962cefd5529d787498))
* **jellyfin:** count an ONA season of a show as one of its seasons ([57a8c69](https://github.com/cedya77/aiometadata/commit/57a8c694453196277cbec9991c3d0e43477631e9))
* **jellyfin:** date Next Up items by the show's latest activity ([d8e6938](https://github.com/cedya77/aiometadata/commit/d8e693818564cc35c3dd2f00f5c16d056fdf69c3))
* **jellyfin:** leave out a resume point another id of the title has since marked watched ([80240f5](https://github.com/cedya77/aiometadata/commit/80240f56683bbf5a8edcd678fdb1cb4fde8f9f2a))
* **jellyfin:** name a tracker's anime episode after the page it is watched on ([71c6ec9](https://github.com/cedya77/aiometadata/commit/71c6ec993c5bb8f47da984d90c46437974d6aaee))
* **jellyfin:** open an anime entry's episode on a show page that numbers it by IMDb id ([625bb70](https://github.com/cedya77/aiometadata/commit/625bb70821c74f524b81063eaabafdac93fdde38))
* **jellyfin:** remember for a minute that a title has no metadata ([5a8967b](https://github.com/cedya77/aiometadata/commit/5a8967b5245109f1978cf584fe8e066bf3316276))
* **jellyfin:** show Next Up under the id a show was marked with ([1fff044](https://github.com/cedya77/aiometadata/commit/1fff044ee5f3783042f7b0ea6f3917b553ac0a06))


## [3.8.1](https://github.com/cedya77/aiometadata/compare/v3.8.0...v3.8.1) (2026-10-26)


### Bug Fixes

* **recommendations:** read each Jellyfin profile's own Simkl history ([945bb6f](https://github.com/cedya77/aiometadata/commit/945bb6f2b5a4ad075faba423cc8136833721384c))


## [3.7.0](https://github.com/cedya77/aiometadata/compare/v3.6.1...v3.7.0) (2026-10-21)


### Features

* **anime:** flag filler, mixed and recap episodes whether or not marking is on ([e22cd9b](https://github.com/cedya77/aiometadata/commit/e22cd9b22685fe8889678aada87e08d347cfeceb))
* **settings:** make the anime TMDB episode cache size and lifetime configurable ([632a46f](https://github.com/cedya77/aiometadata/commit/632a46f501559aee9ff3a89c6cb07a2807158d07))


### Bug Fixes

* **jellyfin:** order Next Up by when the next episode came out ([bb8cd48](https://github.com/cedya77/aiometadata/commit/bb8cd48f6b8cf75f943a0ebb44c9f70d95b7085c))
* **jellyfin:** save finished plays with an odd runtime on Postgres ([60ccccb](https://github.com/cedya77/aiometadata/commit/60ccccb022cb575386cf6cd9c25b8f6721eb6bbe))
* **trackers:** keep the write queue moving when writes wait, hang or stall ([c38f3ae](https://github.com/cedya77/aiometadata/commit/c38f3aebab16af04a9c1cad717a549d14f1de916))


## [3.6.1](https://github.com/cedya77/aiometadata/compare/v3.6.0...v3.6.1) (2026-10-20)


### Bug Fixes

* **jellyfin:** list a dropped anime once instead of once per anime id ([491f490](https://github.com/cedya77/aiometadata/commit/491f4906a71aa5f6fd3d2463bf1a7bd1607efbcc))
* **jellyfin:** play the version a client names in lowercase ([1a9df69](https://github.com/cedya77/aiometadata/commit/1a9df69a7e9d82724b73248be64f11ce4f6add57))
* **jellyfin:** show watched counts and ticks on seasons ([3be414a](https://github.com/cedya77/aiometadata/commit/3be414a273c3e3ecb64617cab67efd575554a9d2))


## v3.6.0

## [3.6.0](https://github.com/cedya77/aiometadata/compare/v3.5.1...v3.6.0) (2026-10-20)


### Features

* **anime:** bring filler marking and episode dates to IMDb, TMDB and every TVDB episode order ([75e81d5](https://github.com/cedya77/aiometadata/commit/75e81d584157a399819d9aa3bb68bb4d79d0e052))
* **anime:** skip or mark filler, mixed canon/filler and recap episodes on every anime provider ([661ba9d](https://github.com/cedya77/aiometadata/commit/661ba9da1ebb798c1733de72ecac9d89f80f6528))
* **art:** serve a smaller copy of cached art when the path names a width ([88385dc](https://github.com/cedya77/aiometadata/commit/88385dc6a228b01aeceeb82ab57fd84956e7e9b1))
* **catalog:** offer a More Like This catalog for a title's similar titles ([01ef1d9](https://github.com/cedya77/aiometadata/commit/01ef1d934661b3a520d3197914fd936dd44b8d8c))
* **collections:** give a folder's focus GIF to apps as its animated poster ([75aae54](https://github.com/cedya77/aiometadata/commit/75aae54fd291c6928e61a1a4d5a192857108c026))
* **dashboard:** export and import instance settings ([8c59f4a](https://github.com/cedya77/aiometadata/commit/8c59f4aca7a9b8e219fa483a31c122f3b8e0de3e))
* **dashboard:** give the Jellyfin tab a profile hero, library, calendar and Next Up view ([88385dc](https://github.com/cedya77/aiometadata/commit/88385dc6a228b01aeceeb82ab57fd84956e7e9b1))
* **jellyfin:** choose TMDB or Simkl for a title's similar titles ([0c48832](https://github.com/cedya77/aiometadata/commit/0c4883284a5efe4fb4c03d194960fba61506cb00))
* **jellyfin:** filter a person's filmography by role ([d22ec82](https://github.com/cedya77/aiometadata/commit/d22ec82a8137389c17730096fd345e5e6e5a3d58))
* **jellyfin:** flag filler and recap episodes for AIOStreams clients ([46ea896](https://github.com/cedya77/aiometadata/commit/46ea896056a5bec7963b743b06930a347b899698))
* **jellyfin:** give titles their original language and mark filler and recap episodes ([77cd76e](https://github.com/cedya77/aiometadata/commit/77cd76e8f00e5027d0b4d5acd0d9d52c67923de6))
* **jellyfin:** import a tracker's watchlist into this server's own list ([7283723](https://github.com/cedya77/aiometadata/commit/7283723390a4727d9ccd8b46d2d87513eba056fc))
* **jellyfin:** keep every viewing in a watch history, rewatches included ([bfeee22](https://github.com/cedya77/aiometadata/commit/bfeee227629519e56ef25c3525adb58b636d9349))
* **jellyfin:** keep no resume point below a minimum share of the runtime ([1b9c6ce](https://github.com/cedya77/aiometadata/commit/1b9c6ce33ea989f642fbd3b68c8924891d32d968))
* **jellyfin:** let each profile choose how much of a title counts as watched ([2ac9719](https://github.com/cedya77/aiometadata/commit/2ac97197a96f973b295d5065f340f0574c6d8cac))
* **jellyfin:** let the main user have a PIN ([1fe16dd](https://github.com/cedya77/aiometadata/commit/1fe16ddf6a165264fb4cd08fba897e8f133b2005))
* **jellyfin:** list a profile's rated titles and dropped shows ([433c85f](https://github.com/cedya77/aiometadata/commit/433c85f01403a145769b49a55f0ec385b092da20))
* **jellyfin:** log each request with the client that made it ([e3d0daa](https://github.com/cedya77/aiometadata/commit/e3d0daa4c4badf547621d5b4312e2d9f3cc38475))
* **jellyfin:** offer streams that need headers to a player that sends them ([e45c84e](https://github.com/cedya77/aiometadata/commit/e45c84e1a1bb6f34bb68039fd7b6c382b5ac8fdb))
* **jellyfin:** push watch state changes to open clients over the socket ([adc6ce1](https://github.com/cedya77/aiometadata/commit/adc6ce1eb9f309aef4d9e0ba6398158a1467acd2))
* **mdblist:** read Up Next and upcoming episodes by the TVDB numbering MDBList names ([3d5867d](https://github.com/cedya77/aiometadata/commit/3d5867d91ca5d4b085a7dacdd2a28e73918cc99d))
* **meta:** serve person metas for TMDB and TVDB person ids ([8b4c883](https://github.com/cedya77/aiometadata/commit/8b4c88389e914d10f34f5badcf65dc18dd4ea5e0))


### Bug Fixes

* **anime:** count an airing anime's episodes into it, past the specials filed with it ([de135b7](https://github.com/cedya77/aiometadata/commit/de135b7d10fbf3d5b304a1956db0dc6d62cd30e1))
* **anime:** find a TVDB episode's Kitsu entry in the id mapping when the anime list has none ([d3cec6c](https://github.com/cedya77/aiometadata/commit/d3cec6cb787b3ea3335adbf74dc97bba6981bf6c))
* **anime:** take a film's TMDB and IMDb ids only where the mapping holds up ([c06ff27](https://github.com/cedya77/aiometadata/commit/c06ff27845b851ae8dc5a7f17ccfe6a82a2c0c17))
* **art:** apply the custom poster pattern to titles with no IMDb, TMDB or TVDB id when the poster proxy is on ([55e6c04](https://github.com/cedya77/aiometadata/commit/55e6c04d24e52d5ab22443d1d3b7233f64f5ed50)), closes [#825](https://github.com/cedya77/aiometadata/issues/825)
* **jellyfin:** a profile kept apart from the account with no tracker connected reads no tracker ([88385dc](https://github.com/cedya77/aiometadata/commit/88385dc6a228b01aeceeb82ab57fd84956e7e9b1))
* **jellyfin:** accept a socket opened through the account alias ([d4b7b31](https://github.com/cedya77/aiometadata/commit/d4b7b31883bf415a580931bba98e59f007860f89))
* **jellyfin:** ask only for a PIN when switching users ([b09988a](https://github.com/cedya77/aiometadata/commit/b09988af208e0ff6d82de7aa05d283c1e94866ff))
* **jellyfin:** bring an undropped MDBList show back to Next Up straight away ([f2daa84](https://github.com/cedya77/aiometadata/commit/f2daa84307bc52fd470ef3dc1a20c2c7b0b94268))
* **jellyfin:** build filmography and similar title cards from ids and art alone ([03459d1](https://github.com/cedya77/aiometadata/commit/03459d16f406e4d5211d71a8649e40f008cfd5f0))
* **jellyfin:** clear a title's other watchlist spellings when it is removed, and share one identity rule ([c8c9efb](https://github.com/cedya77/aiometadata/commit/c8c9efbc50db5be9655c1a4a821546dcbd2ba601))
* **jellyfin:** clear a title's score when its rating is cleared ([6bea67f](https://github.com/cedya77/aiometadata/commit/6bea67f7dff09f3fdbfae5a8b93d9d721dcba5c2))
* **jellyfin:** date titles on the server's own watchlist by when they were added ([ab2e690](https://github.com/cedya77/aiometadata/commit/ab2e690948143bd5ae46e807714de154fe33c964))
* **jellyfin:** drop a show taken off an MDBList watchlist from Upcoming straight away ([bbbb3a8](https://github.com/cedya77/aiometadata/commit/bbbb3a838ae7a576a6bc5b6d0c5d6aa071d28541))
* **jellyfin:** give only Apple TV the YouTube app's trailer links ([a7c6eac](https://github.com/cedya77/aiometadata/commit/a7c6eac18a2dc8bd496ca7df0e46098b7ed96ae3))
* **jellyfin:** index started shows a tracker gives no total for after each sync ([6019bac](https://github.com/cedya77/aiometadata/commit/6019bac55e652c0b80acd5b3d84fb5cf0f68f54f))
* **jellyfin:** keep a show's other MDBList episodes watched when one is unwatched ([701ba38](https://github.com/cedya77/aiometadata/commit/701ba383a8fb716de6be1d0159c6dc87d4983234))
* **jellyfin:** keep a title bookmarked across its anime and show copies ([1f04c93](https://github.com/cedya77/aiometadata/commit/1f04c9381c56569d69b361cf0ca24abfcce03944))
* **jellyfin:** keep an anime episode's TMDB spelling in step with its others ([15a9a78](https://github.com/cedya77/aiometadata/commit/15a9a7893cfeeee035195ff271c822d682261823))
* **jellyfin:** list the watchlist identity cache settings in the dashboard ([895193a](https://github.com/cedya77/aiometadata/commit/895193a9d80400a028965336f43338bb2a4ce2d0))
* **jellyfin:** load every subtitle when a player asks for all of them at once ([7f83303](https://github.com/cedya77/aiometadata/commit/7f83303322ce6dc1189688ca3b52f2558e8918a8))
* **jellyfin:** mark MDBList shows watched from their aired episode total ([f8b709b](https://github.com/cedya77/aiometadata/commit/f8b709b04c15c1c6ffa1a585fd347797ab49028b))
* **jellyfin:** mark PublicMetaDB shows watched from TMDB's aired episode total ([d264059](https://github.com/cedya77/aiometadata/commit/d264059b1575d4a07f16bc5566f3651a669a5254))
* **jellyfin:** open a cast member's own profile and filmography instead of a namesake ([5a968ba](https://github.com/cedya77/aiometadata/commit/5a968bad68609121086be8064e397b57107946e5))
* **jellyfin:** push a favourite or rating change to open clients ([3f9fb4b](https://github.com/cedya77/aiometadata/commit/3f9fb4b0de3bda63d00cf5064afaaf2e6ae6d880))
* **jellyfin:** push a position moved while paused to open clients ([3892bc2](https://github.com/cedya77/aiometadata/commit/3892bc2f0c9e16723f0ae633dc1609204aac27f2))
* **jellyfin:** read a completed Simkl anime film as a watched film ([596b9eb](https://github.com/cedya77/aiometadata/commit/596b9eb624f867f10e5668b99a47239371fed789)), closes [#833](https://github.com/cedya77/aiometadata/issues/833)
* **jellyfin:** send AIOStreams the release details while still naming the app ([1a03628](https://github.com/cedya77/aiometadata/commit/1a0362823a0426f945e2bec4b423795713cf46c6))
* **jellyfin:** show a drop or undrop on the first press ([8c098b2](https://github.com/cedya77/aiometadata/commit/8c098b27245e84ae3fc096fc691f9ae62099a1d5))
* **jellyfin:** show a favourite on the first press when the watchlist is read uncached ([af1fe94](https://github.com/cedya77/aiometadata/commit/af1fe942202f1c80a3fe51aa8c6cf7cb424792b6))
* **jellyfin:** show a premiere once in Upcoming when its show arrives under two ids ([d0c6f4e](https://github.com/cedya77/aiometadata/commit/d0c6f4ee4572dbc60cae37e8d65277dd76c6fa45))
* **jellyfin:** show a started show's watched mark on the first search ([21f7cc6](https://github.com/cedya77/aiometadata/commit/21f7cc62843ce38c0be953d2f32c5b91b442cbda))
* **jellyfin:** show a title that comes with landscape art, such as an Up Next episode, in landscape ([02bb3f8](https://github.com/cedya77/aiometadata/commit/02bb3f8e7aae731b007bee9c509f9b3d73c0b7ca))
* **jellyfin:** show an anime episode once in Continue Watching when a tracker has a newer position ([ab0e58a](https://github.com/cedya77/aiometadata/commit/ab0e58a198b1f950a4fee53d7867eb4e23b00a5d))
* **jellyfin:** show the watchlist as favourites on every client ([55bbfcd](https://github.com/cedya77/aiometadata/commit/55bbfcd5a3635fe2ae1c5dc2665d06a99edbe148))
* **mdblist:** place a show MDBList knows only by TMDB at its TVDB episode in history ([46988f6](https://github.com/cedya77/aiometadata/commit/46988f6a70285b8583319d2dd035f1aa7fa75832))
* **meta:** keep a series' TMDB and TVDB ids when IMDb or TVmaze builds it ([9b539c7](https://github.com/cedya77/aiometadata/commit/9b539c7f51bba397d2405679026d643bd2d47ad1))
* **meta:** weigh a non-English title's original-language TMDB art in every build ([3632743](https://github.com/cedya77/aiometadata/commit/36327438047eb76bd6fb1318f53c07842e320dc1))
* **posters:** keep a landscape poster landscape in the image cache ([eb88102](https://github.com/cedya77/aiometadata/commit/eb881026ff22a1065b89f86ca85995ae82e31813))
* **tracking:** send a Kitsu episode missing from the anime mapping to Simkl by its MAL id ([fcf9f68](https://github.com/cedya77/aiometadata/commit/fcf9f680e9923410da592280824f87608a324fc4))
* **tvdb:** give anime the textless TVDB backdrop instead of the titled one ([ee49829](https://github.com/cedya77/aiometadata/commit/ee498297aa4ce7d323de8f2dcc53058ec9fa567f))
* **tvdb:** keep genuine YouTube series in TVDB search results ([#827](https://github.com/cedya77/aiometadata/issues/827)) ([d5b2765](https://github.com/cedya77/aiometadata/commit/d5b27650cae3e9b198e4ca137766de4d831138a9))


### Performance Improvements

* **jellyfin:** mark a title watched once playback passes the threshold, without waiting for a stop ([63ab9b0](https://github.com/cedya77/aiometadata/commit/63ab9b0d4a73234b29e3908185046b52df6ca8eb))


## v3.5.1

## [3.5.1](https://github.com/cedya77/aiometadata/compare/v3.5.0...v3.5.1) (2026-10-14)


### Bug Fixes

* **catalogs:** give merged catalogs a poster shape that matches their sources by default ([a46b4b1](https://github.com/cedya77/aiometadata/commit/a46b4b11f8dac827533dae605892390737d4a2c9))
* **jellyfin:** follow Simkl anime into their next season ([5101be6](https://github.com/cedya77/aiometadata/commit/5101be6d339b7cc6a41f9e3a817412752b5cd642))
* **jellyfin:** list watchlisted shows in Upcoming ([73fb676](https://github.com/cedya77/aiometadata/commit/73fb6767186585bcddb53173b2bdabd2e5cd9e5c))
* **jellyfin:** reach the stream addon from apps whose device name is not plain ASCII ([d6f4ea0](https://github.com/cedya77/aiometadata/commit/d6f4ea0e97ff3ad9cf284c93db1d03d4a249d09a))
* **jellyfin:** send anime films in the watchlist and favourites as movies ([600cae1](https://github.com/cedya77/aiometadata/commit/600cae196bb72178323dd3455e9c0b4127dd8c75))
* **jellyfin:** show a watchlist change in Upcoming straight away ([2225074](https://github.com/cedya77/aiometadata/commit/222507491418d160deadf47a1f9f0d4e63869420))


## v3.5.0

## [3.5.0](https://github.com/cedya77/aiometadata/compare/v3.4.1...v3.5.0) (2026-10-13)


### Features

* **anime:** show anime episodes as out on their earliest release or their English dub ([e766d94](https://github.com/cedya77/aiometadata/commit/e766d9425d536a2946d7f384599db8f0e80afcdb))
* **catalogs:** let custom manifest catalogs turn caching off with a TTL of 0 ([a2da87c](https://github.com/cedya77/aiometadata/commit/a2da87c23728ef3c5307f9c8abedd55659691c9e))
* **catalogs:** list the titles favourited on the Jellyfin server as watchlist catalogs, sortable and per user ([e82f00d](https://github.com/cedya77/aiometadata/commit/e82f00d795fa4788aa32212087cbecfbc0be7359))
* **catalogs:** option to keep a custom manifest addon's own art ([8b0a281](https://github.com/cedya77/aiometadata/commit/8b0a2812c731fefb643de8fd861ce7d1266b20ec))
* **collections:** studio logo row in Anime Essentials ([4bdbf99](https://github.com/cedya77/aiometadata/commit/4bdbf995b450e6298f787a37fd9f837eadbb9616))
* **configure:** set the poster shape of selected catalogs in bulk ([7d01bd1](https://github.com/cedya77/aiometadata/commit/7d01bd18f1c75840b8178e54e9ed3397ca97125e))
* **jellyfin:** carry audio and subtitle language lists in the user configuration ([7ad1568](https://github.com/cedya77/aiometadata/commit/7ad1568c462b3b42f12457c024d8fec6ddae2554))
* **jellyfin:** choose whether the Upcoming row lists caught-up shows or everything airing ([6e80683](https://github.com/cedya77/aiometadata/commit/6e8068351d71d3b5fefa9cbf2270ca346d88e5a4))
* **jellyfin:** download movies and episodes through the standard Jellyfin endpoint ([be15058](https://github.com/cedya77/aiometadata/commit/be150589b226a01f7ecfb42cd792f04e875bae56))
* **jellyfin:** keep the server's own watchlist alongside picked tracker shelves ([2ee661b](https://github.com/cedya77/aiometadata/commit/2ee661be0dade57f9a0f02af30194aa153daec49))
* **jellyfin:** option to keep unaired episodes playable ([8026134](https://github.com/cedya77/aiometadata/commit/802613490841bbe400bca91dd41b2b68694dedd1))
* **jellyfin:** pick the order skip marker sources are asked in ([3ab80f8](https://github.com/cedya77/aiometadata/commit/3ab80f805f19dc440580ebb9d3cec3cb25b5b955))
* **jellyfin:** protect a user with a PIN ([93938ed](https://github.com/cedya77/aiometadata/commit/93938edd9f376e12e905602e252df0f7cc1eaccc))
* **jellyfin:** suggest titles as you type through Search/Hints, from LumiereDB ([78f5738](https://github.com/cedya77/aiometadata/commit/78f57383fab1b780b778b42cbd170c711bb6d5c0))
* **jellyfin:** tag collection tiles and rows whose title the builder hides ([76a14ca](https://github.com/cedya77/aiometadata/commit/76a14ca8527bbd3906623561bf5bf9882eddf5ea))
* **jellyfin:** tell the stream addon which app the streams are for ([a6b622c](https://github.com/cedya77/aiometadata/commit/a6b622c528986bfaa0bf1409e8627437f5765b36))
* **mal:** add an Enable Jikan (MAL) setting to turn MAL catalogs, search and metadata off ([8f13e68](https://github.com/cedya77/aiometadata/commit/8f13e683767f82ddd929094401269eb64fd3093f))
* **mal:** offer None in the MAL Genres catalog ([52b1d36](https://github.com/cedya77/aiometadata/commit/52b1d36890e5d9dd4b663cfe1da7d76c8455c4b3))
* **manifest:** accept tags as path segments, so each tagged install has its own URL ([7f0684c](https://github.com/cedya77/aiometadata/commit/7f0684c81958fdadf2acb8fe356535ba2f76a1c1))
* **meta:** choose which country's age rating is shown ([#821](https://github.com/cedya77/aiometadata/issues/821)) ([066572b](https://github.com/cedya77/aiometadata/commit/066572b3b6a1d4247bbf76dc921d1328e3aa156f))
* **publicmetadb:** add public lists by link ([5df1294](https://github.com/cedya77/aiometadata/commit/5df1294425f6f5ee8aeb5f9977e2be47ee29aab1)), closes [#791](https://github.com/cedya77/aiometadata/issues/791)
* **simkl:** count a watch at the same progress as the played threshold ([b6ba7e0](https://github.com/cedya77/aiometadata/commit/b6ba7e0f4548ee15a5cea00e751dd6956a33f8a9))


### Bug Fixes

* add missing timezone alias ([#788](https://github.com/cedya77/aiometadata/issues/788)) ([0f339e1](https://github.com/cedya77/aiometadata/commit/0f339e1d7da7e4fa93c2f748c3cac3d0e5eedf84))
* **anilist:** keep the date each list entry was added ([716cbc1](https://github.com/cedya77/aiometadata/commit/716cbc14d4e2dcf1d5b610456d5d8fb5b30ff0f6))
* **catalogs:** keep a merged catalog's user-specific sources when the export includes them ([329136c](https://github.com/cedya77/aiometadata/commit/329136c074f998e64eef265cdfeca6209a0a1cc9))
* **config:** change a saved configuration only with its password or an owning session ([4dd3e24](https://github.com/cedya77/aiometadata/commit/4dd3e246bba937bca7966ee0a9bcd4bbff3d27a1))
* **dashboard:** count each title once in a configuration's played and in-progress figures ([e1c9cc6](https://github.com/cedya77/aiometadata/commit/e1c9cc6a0934e3cef5221d0cbfe1ad75af200332))
* **dashboard:** count only server errors and rate limits in the error rate, and name the routes behind them ([db20ddc](https://github.com/cedya77/aiometadata/commit/db20ddcaf5900c5631d1650b40a6a5874fcb8e7e))
* **dashboard:** give the dashboard tabs a subtler focus ring ([82e71b4](https://github.com/cedya77/aiometadata/commit/82e71b4a38e021c03915f20b18eb0d310b71eeec))
* **dashboard:** read the error rate over the last 24 hours and today's requests by the viewer's own day ([f589b4a](https://github.com/cedya77/aiometadata/commit/f589b4ad9dd867f40c603eb89a9c399e4d912f95))
* **dashboard:** show Lumiere searches in the Performance tab ([1b36993](https://github.com/cedya77/aiometadata/commit/1b36993558078933ff80a57212935900120bfd64))
* **docker:** pull base images from the Docker Hub mirror on mirror.gcr.io ([5a98a4e](https://github.com/cedya77/aiometadata/commit/5a98a4e3d000b7dbad6fcea3e070d28285470753))
* **id-mappings:** only backfill Wikidata TVDB and TVmaze ids into dins series rows ([#798](https://github.com/cedya77/aiometadata/issues/798)) ([3768817](https://github.com/cedya77/aiometadata/commit/37688179d6e1683831119e188f03a1ecc85bbd3e))
* **jellyfin:** ask MDBList for upcoming episodes only when it is the chosen tracker ([93f5c0d](https://github.com/cedya77/aiometadata/commit/93f5c0db3be2be6f7f86a1a481a63820bf5f10af))
* **jellyfin:** clear a resume point that was cleared on the tracker ([2952dfb](https://github.com/cedya77/aiometadata/commit/2952dfb0008d19383a6cb7a852085e99d046a3ab))
* **jellyfin:** count a collection's titles rather than its catalogs ([39fc52b](https://github.com/cedya77/aiometadata/commit/39fc52b6e5813f90527f99a8bf54bbb11b29345a))
* **jellyfin:** count an episode unmarked here as unwatched in its show's total ([31e92a7](https://github.com/cedya77/aiometadata/commit/31e92a7125f8103134624e7925c9539995d1c906))
* **jellyfin:** date favourites by when they were added ([e121674](https://github.com/cedya77/aiometadata/commit/e121674d34a9ab028c21fb68c0599a98394946c0))
* **jellyfin:** drop the show when an episode or season is disliked ([59c4d36](https://github.com/cedya77/aiometadata/commit/59c4d36a461b77681c0e9d55abb39691321e906d))
* **jellyfin:** give a filmography the configured art and watched marks, a page at a time ([89c415b](https://github.com/cedya77/aiometadata/commit/89c415be4bf3cff7a8b2bbe576fc8a5c817d06f2))
* **jellyfin:** give each search suggestion an artists list, as clients built on the Kotlin SDK require ([eaafb06](https://github.com/cedya77/aiometadata/commit/eaafb06fc90e04a23b1774c09f7a2055ae8c2d4f))
* **jellyfin:** give similar titles the configured posters and art ([9df7899](https://github.com/cedya77/aiometadata/commit/9df789940a2195737ad220cae9c470b81dfab8f8))
* **jellyfin:** index started shows a list finds unindexed ([cdc53a6](https://github.com/cedya77/aiometadata/commit/cdc53a6c4a920bcd90a8851e070c435f6ddd42f2))
* **jellyfin:** keep a trailer's YouTube link to the video's own id ([e556163](https://github.com/cedya77/aiometadata/commit/e55616335e70a18d444023ae5825f0e80e7d6eca))
* **jellyfin:** keep an aired episode in Upcoming until Next Up lists it ([fe17561](https://github.com/cedya77/aiometadata/commit/fe1756173cdd2583866836c9ebc9a549480583f3))
* **jellyfin:** keep media source ids in their bare form ([7562a6b](https://github.com/cedya77/aiometadata/commit/7562a6b2b1d516826743fa62583f507d34c7e712))
* **jellyfin:** keep titles that read as unwatched out of the activity history ([153f2fb](https://github.com/cedya77/aiometadata/commit/153f2fb0609f10cb1d719f564c3cab124c7f6e84))
* **jellyfin:** list a person's whole filmography when no limit is asked ([265c95f](https://github.com/cedya77/aiometadata/commit/265c95f8591cc5b916140cb64645db7aec53b7df))
* **jellyfin:** list a title's fetched streams when it is opened again ([03c94df](https://github.com/cedya77/aiometadata/commit/03c94dff31d73c1e9cf6c6ac964cee873f301216))
* **jellyfin:** list each watch once in the activity history ([e1c9cc6](https://github.com/cedya77/aiometadata/commit/e1c9cc6a0934e3cef5221d0cbfe1ad75af200332))
* **jellyfin:** list unreleased movies from every watchlist in Upcoming ([d4fa4fe](https://github.com/cedya77/aiometadata/commit/d4fa4fe42728d2b1e02889f719441849e4175919))
* **jellyfin:** mark watched titles in similar items ([e743ebd](https://github.com/cedya77/aiometadata/commit/e743ebd01c055744a598af61626ab29a2d11e45a))
* **jellyfin:** open a title at once when its versions are resolved on open ([5449a11](https://github.com/cedya77/aiometadata/commit/5449a118dac2905c50bc60393cdc280bacb2c8e3))
* **jellyfin:** pick up MDBList watches marked with a past date ([596a1f5](https://github.com/cedya77/aiometadata/commit/596a1f562e05466db3f8a9f5773c6fa60ba1f85b))
* **jellyfin:** play the default version when "Load the stream list" is picked ([fe70827](https://github.com/cedya77/aiometadata/commit/fe70827a014b065e8a9a1bdbbb0968bca205eeab))
* **jellyfin:** refresh MDBList Up Next when a followed show's next episode airs ([7826c17](https://github.com/cedya77/aiometadata/commit/7826c17ebad9ea1bfaa75d5a95703a8bf234db95))
* **jellyfin:** return the neighbouring episodes for AdjacentTo ([3b102b0](https://github.com/cedya77/aiometadata/commit/3b102b0ef41ce6f43d03621e5b42f5344a0e8f9d))
* **jellyfin:** reuse a title's stream list for three minutes by default ([28610bb](https://github.com/cedya77/aiometadata/commit/28610bb3837d6f27085198406e2a44c4a8ff2998))
* **jellyfin:** send artwork at the width the client asks for ([679fdbf](https://github.com/cedya77/aiometadata/commit/679fdbf42e3dc41d8d2c349f5f6206e821d1ef27))
* **jellyfin:** serve profile pictures at /UserImage ([8552807](https://github.com/cedya77/aiometadata/commit/855280752d863c9784625a0b723db6f1acf73ec6))
* **jellyfin:** show a title once when several watchlists list it ([3be7c06](https://github.com/cedya77/aiometadata/commit/3be7c06f063a1c79d78c9504cc15b635027bc6ea))
* **jellyfin:** show watchlisted movies on the calendar ([5c51996](https://github.com/cedya77/aiometadata/commit/5c51996b70f4421291f8c60daa4cb788f222c921))
* **jellyfin:** sign out devices of a user removed from the configuration ([d29bd1a](https://github.com/cedya77/aiometadata/commit/d29bd1a8e2bfd57caddce5619266655b4d26004e))
* **jellyfin:** use the PublicMetaDB watchlist for favourites without its catalog ([fc14f9d](https://github.com/cedya77/aiometadata/commit/fc14f9d9f9f8a10ceb1bdb7a0fbb36a52662a94a))
* **mal:** pick up a new season's episodes once it premieres ([d85b4e1](https://github.com/cedya77/aiometadata/commit/d85b4e10d232e66cce10dd1555c92e8f4c9c7e60))
* **mal:** read MAL from the public Tenrai API now that the public Jikan API has shut down ([8f13e68](https://github.com/cedya77/aiometadata/commit/8f13e683767f82ddd929094401269eb64fd3093f))
* **mal:** show a whole decade when its catalog's genre is None ([6239804](https://github.com/cedya77/aiometadata/commit/6239804e284359dac39d84eb06a9ec91df10698a))
* **manifest:** leave the Rate Me button out of Catalog Mode Only installs, so it shows once from the install that supplies meta ([62403be](https://github.com/cedya77/aiometadata/commit/62403be176401f66d62c9c7d67ee9063aac33b3d))
* **mdblist:** skip MDBList until a long Retry-After passes instead of waiting it out ([68cd967](https://github.com/cedya77/aiometadata/commit/68cd96766bb6d3cc05a94540d79181e0c2754b67))
* **search:** resolve Lumiere and IMDb search results with the configured meta provider ([#795](https://github.com/cedya77/aiometadata/issues/795)) ([a4c67c3](https://github.com/cedya77/aiometadata/commit/a4c67c30a489d087b63bc23e7a0ecac2a9743e2e))
* serve rating page titles, imported manifests and proxied art in their own formats ([6a2fe46](https://github.com/cedya77/aiometadata/commit/6a2fe4611040dce8bd54bd617430eabf2d518aaa))
* **tmdb:** try pt-PT before English for pt-BR metadata ([#796](https://github.com/cedya77/aiometadata/issues/796)) ([189718c](https://github.com/cedya77/aiometadata/commit/189718c625d57a0d317c730799d9a5d15db069ed))
* **tvdb:** read Alternate Order 2 and Alternate DVD Order from their seasons ([4697283](https://github.com/cedya77/aiometadata/commit/4697283145c9db569978017a889d00d2518d3d48))
* **watch-tracking:** lower AniList and MyAnimeList progress when episodes are unwatched ([97cf591](https://github.com/cedya77/aiometadata/commit/97cf591070d8fc07717bce2108eee955b9074f4c))
* **watch-tracking:** unwatch a season on PublicMetaDB one episode at a time ([b76802e](https://github.com/cedya77/aiometadata/commit/b76802e5c1e1880c41cbe9fb6bef0bad99ebfa87))


