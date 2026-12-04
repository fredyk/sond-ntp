# sond-ntp

Keeps a Sond box's clock on time from two or three NTP servers of different operators.

Each round asks every server once (NTPv4, RFC 5905) and keeps only replies that answer its own
request, come from a synchronised server and have a sane round trip. The clock moves only when at
least two answers agree within 100 ms and they are a majority: one wrong server is outvoted, and a
single answer is never enough. Offsets of 128 ms or more step the clock; smaller ones are slewed by
the kernel.

    sond-ntp [--once] [--dry-run] <server> <server> [<server>]

A server is `host` or `host:port`. Rounds run every 64 s until the first agreement, then every
1024 s, with one line per round on stderr.

Build: `sondc sond-ntp.snd --freestanding -o sond-ntp`. Tests: `sond test sond-ntp_test.snd`.

Apache-2.0.
