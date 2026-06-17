# Jenner compatibility tests

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
is a small, self-contained SAS bundle built from code in this repository
and run on the Jenner SAS engine. They let you reproduce, in one command,
the runs we captured.

## What's in here

```
jenner-check/
├── README.md            # this file
├── run_jenner.sh        # mac/linux runner (curl-based)
├── run_jenner.bat       # windows runner
├── run_jenner.sas       # SAS-side runner
├── t001_lrt_strat_cox_reduced/
│   ├── script.sas       # the SAS under test
│   ├── autoexec.sas     # options applied before the script
│   ├── expected.json    # pinned stable fields from the captured run
│   └── expected/        # human-readable log / output / artifact URLs
└── t002_lrt_strat_cox_multi_strata/
    └── …
```

## How to run it

From inside this directory:

```bash
cd jenner-check/
./run_jenner.sh --all          # run every bundle, print a pass/fail summary
./run_jenner.sh t001_lrt_strat_cox_reduced   # run just one
```

The runner concatenates each bundle's `autoexec.sas` and `script.sas`,
submits them to the Jenner API, and prints the status, exit code, and the
first lines of the log. You can also paste any `script.sas` into the hosted
workspace at [jenneranalytics.com](https://jenneranalytics.com) and run it
there.

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`.
